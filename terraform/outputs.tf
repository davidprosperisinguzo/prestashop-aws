# VPC Outputs
output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "vpc_cidr" {
  description = "VPC CIDR block"
  value       = module.networking.vpc_cidr
}

# Subnet Outputs
output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.networking.private_subnet_ids
}

# RDS Outputs
output "db_endpoint" {
  description = "RDS MySQL endpoint for PrestaShop database"
  value       = module.database.db_endpoint
}

output "db_name" {
  description = "Database name"
  value       = module.database.db_name
}

output "db_port" {
  description = "Database port"
  value       = module.database.db_port
}

output "db_username" {
  description = "Database master username"
  value       = module.database.db_username
  sensitive   = true
}

# EC2 Instance Outputs
output "instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "instance_public_ip" {
  description = "Public IP address for connecting to PrestaShop"
  value       = module.compute.instance_public_ip
}

output "instance_public_dns" {
  description = "Public DNS name"
  value       = module.compute.instance_public_dns
}

output "ssh_private_key_path" {
  description = "Path to SSH private key (for Ansible connection)"
  value       = module.compute.ssh_private_key_path
  sensitive   = true
}

output "ssh_key_name" {
  description = "SSH key pair name"
  value       = module.compute.ssh_key_name
}

# Security Group Outputs
output "security_group_id" {
  description = "Security group ID for the PrestaShop server"
  value       = module.security.prestashop_sg_id
}

# Database Security Group
output "rds_security_group_id" {
  description = "Security group ID for RDS"
  value       = module.database.db_security_group_id
}