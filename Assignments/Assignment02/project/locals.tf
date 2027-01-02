locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }

  resource_prefix = "${var.project_name}-"

  backend_servers = [
    {
      name        = "web-1"
      suffix      = "web-1"
      script_path = "scripts/apache-setup.sh"
    },
    {
      name        = "web-2"
      suffix      = "web-2"
      script_path = "scripts/apache-setup.sh"
    },
    {
      name        = "web-3"
      suffix      = "web-3"
      script_path = "scripts/apache-setup.sh"
    }
  ]
}
