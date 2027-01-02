terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Ubuntu AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Networking Module
module "networking" {
  source       = "./modules/networking"
  project_name = var.project_name
  vpc_cidr     = var.vpc_cidr
  public_cidr  = var.public_subnet_cidr
}

# Security Module
module "security" {
  source       = "./modules/security"
  project_name = var.project_name
  vpc_id       = module.networking.vpc_id
  my_ip        = var.my_ip
}

# Nginx Proxy Server
module "nginx_server" {
  source            = "./modules/webserver"
  env_prefix        = local.resource_prefix
  instance_name     = "nginx-proxy"
  instance_type     = var.instance_type
  ami_id            = data.aws_ami.ubuntu.id
  availability_zone = var.availability_zone
  subnet_id         = module.networking.public_subnet_id
  security_group_id = module.security.nginx_sg_id
  public_key        = var.public_key_path
  script_path       = "scripts/nginx-setup.sh"
  instance_suffix   = "nginx"
  common_tags       = local.common_tags

  backend_private_ips = [
    for server in module.backend_servers : server.private_ip
  ]
}

# Three Apache Backend Servers
module "backend_servers" {
  for_each = {
    for server in local.backend_servers : server.name => server
  }

  source            = "./modules/webserver"
  env_prefix        = local.resource_prefix
  instance_name     = each.value.name
  instance_type     = var.instance_type
  ami_id            = data.aws_ami.ubuntu.id
  availability_zone = var.availability_zone
  subnet_id         = module.networking.public_subnet_id
  security_group_id = module.security.backend_sg_id
  public_key        = var.public_key_path
  script_path       = each.value.script_path
  instance_suffix   = each.value.suffix
  common_tags       = local.common_tags
}

# Outputs
output "nginx_public_ip" {
  value = module.nginx_server.public_ip
}

output "apache_backend_private_ips" {
  value = [
    for server in module.backend_servers : server.private_ip
  ]
}
