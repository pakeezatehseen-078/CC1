output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = module.networking.public_subnet_id
}

output "security_group_id" {
  description = "ID of the Nginx security group"
  value       = module.security.nginx_sg_id
}

output "webserver_url" {
  description = "Nginx server URL"
  value       = "http://${module.nginx_server.public_ip}"
}
