variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "db_subnet_ids" {
  description = "List of subnet IDs for the DB subnet group"
  type        = list(string)
}

variable "vpc_security_group_id" {
  description = "Security group ID for the VPC"
  type        = string
}

variable "db_allocated_storage" {
  description = "Allocated storage for RDS in GB"
  type        = number
  default     = 20
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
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
  description = "MySQL master password"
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
  description = "Enable Multi-AZ deployment"
  type        = bool
  default     = false
}

variable "db_publicly_accessible" {
  description = "Make RDS endpoint publicly accessible"
  type        = bool
  default     = false
}

variable "db_skip_final_snapshot" {
  description = "Skip final snapshot on deletion"
  type        = bool
  default     = true
}

variable "db_deletion_protection" {
  description = "Enable deletion protection"
  type        = bool
  default     = false
}