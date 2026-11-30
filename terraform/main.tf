# PrestaShop AWS Infrastructure
# This Terraform configuration provisions:
# 1. VPC with public, private, and database subnets
# 2. RDS MySQL database for PrestaShop
# 3. EC2 instance with PrestaShop application

# Networking Module
module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  db_subnet_cidrs      = var.db_subnet_cidrs
}

# Security Module
module "security" {
  source = "./modules/security"

  project_name     = var.project_name
  vpc_id           = module.networking.vpc_id
  vpc_cidr         = var.vpc_cidr
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

# Database Module
module "database" {
  source = "./modules/database"

  project_name           = var.project_name
  db_subnet_ids          = module.networking.db_subnet_ids
  vpc_security_group_id  = module.security.rds_sg_id
  db_allocated_storage   = var.db_allocated_storage
  db_instance_class      = var.db_instance_class
  db_name                = var.db_name
  db_username            = var.db_username
  db_password            = var.db_password
  db_multi_az            = var.db_multi_az
  db_publicly_accessible = var.db_publicly_accessible
  db_skip_final_snapshot = var.db_skip_final_snapshot
  db_deletion_protection = var.db_deletion_protection
}

# Compute Module
module "compute" {
  source = "./modules/compute"

  project_name         = var.project_name
  public_subnet_ids    = module.networking.public_subnet_ids
  security_group_id    = module.security.prestashop_sg_id
  instance_type        = var.instance_type
  ssh_private_key_path = var.ssh_private_key_path
}