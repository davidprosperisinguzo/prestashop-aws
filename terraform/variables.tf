# AWS Region Configuration
variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "eu-west-2"
}

# Project Configuration
variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "prestashop"
}

# VPC Configuration
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "db_subnet_cidrs" {
  description = "CIDR blocks for database subnets"
  type        = list(string)
  default     = ["10.0.21.0/24", "10.0.22.0/24"]
}

# EC2 Instance Configuration
variable "instance_type" {
  description = "EC2 instance type for PrestaShop application"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "IPv4 CIDR allowed for SSH access"
  type        = string
  default     = "0.0.0.0/0"

  validation {
    condition     = can(cidrhost(var.allowed_ssh_cidr, 0)) && can(cidrnetmask(var.allowed_ssh_cidr))
    error_message = "Set allowed_ssh_cidr to a valid IPv4 CIDR."
  }
}

variable "ssh_private_key_path" {
  description = "Local path for generated EC2 private key"
  type        = string
  default     = "~/.ssh/prestashop-key.pem"
}

# RDS MySQL Database Configuration
variable "db_instance_class" {
  description = "RDS instance class for MySQL database"
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Allocated storage for RDS in GB"
  type        = number
  default     = 20
}

variable "db_name" {
  description = "Database name for PrestaShop"
  type        = string
  default     = "prestashop"
}

variable "db_username" {
  description = "Master username for RDS"
  type        = string
  default     = "prestashop_admin"
}

variable "db_password" {
  description = "MySQL master password (supply through TF_VAR_db_password, not a tfvars file)"
  type        = string
  sensitive   = true

  validation {
    condition = (
      length(var.db_password) >= 8 &&
      length(var.db_password) <= 41 &&
      can(regex("^[!-~]+$", var.db_password)) &&
      !strcontains(var.db_password, "/") &&
      !strcontains(var.db_password, "@") &&
      !strcontains(var.db_password, "\"")
    )
    error_message = "The MySQL master password must be 8-41 printable ASCII characters without spaces, '/', '@', or double quotes."
  }
}

variable "db_multi_az" {
  description = "Whether to enable Multi-AZ for RDS"
  type        = bool
  default     = false
}

variable "db_publicly_accessible" {
  description = "Whether RDS instance is publicly accessible"
  type        = bool
  default     = false
}

variable "db_skip_final_snapshot" {
  description = "Whether to skip final snapshot on RDS deletion"
  type        = bool
  default     = true
}

variable "db_deletion_protection" {
  description = "Whether to enable deletion protection for RDS"
  type        = bool
  default     = false
}

# PrestaShop Configuration
variable "prestashop_version" {
  description = "PrestaShop version to install"
  type        = string
  default     = "8.1.5"
}