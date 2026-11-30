variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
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

variable "db_port" {
  description = "Port used by the RDS database"
  type        = number
  default     = 3306
}