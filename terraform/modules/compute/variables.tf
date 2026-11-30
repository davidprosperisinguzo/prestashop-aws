variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs"
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group ID for the instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "ssh_private_key_path" {
  description = "Local path for the generated EC2 private key"
  type        = string
  default     = "~/.ssh/prestashop-key.pem"
}
