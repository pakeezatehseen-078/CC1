# Assignment 02 - Terraform Infrastructure

## Project Overview
This project uses Terraform to create AWS infrastructure through reusable modules.

## Project Structure
- main.tf: Main Terraform configuration.
- variables.tf: Input variables.
- outputs.tf: Output values.
- locals.tf: Local values and common tags.
- terraform.tfvars: Variable values.
- modules/networking: Networking resources.
- modules/security: Security groups.
- modules/webserver: Web server configuration.
- scripts: Apache and Nginx installation scripts.

## Technologies Used
- Terraform
- AWS
- Ubuntu Linux
- Bash Scripts

## AWS Configuration
AWS CLI is configured using:
- Region: ap-south-1
- Output format: json

## Terraform Commands
Initialize Terraform:
terraform init

Validate configuration:
terraform validate

Check execution plan:
terraform plan

Apply infrastructure:
terraform apply

## Web Servers
The project includes:
- Apache Web Server
- Nginx Web Server

## Conclusion
This project demonstrates Terraform modules, variables, outputs, AWS infrastructure, security groups, and web server automation.
