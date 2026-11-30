output "db_endpoint" {
  description = "RDS instance endpoint"
  value       = aws_db_instance.prestashop_mysql.endpoint
}

output "db_address" {
  description = "RDS instance address"
  value       = aws_db_instance.prestashop_mysql.address
}

output "db_port" {
  description = "RDS instance port"
  value       = aws_db_instance.prestashop_mysql.port
}

output "db_instance_id" {
  description = "RDS instance ID"
  value       = aws_db_instance.prestashop_mysql.id
}

output "db_name" {
  description = "Database name"
  value       = aws_db_instance.prestashop_mysql.db_name
}

output "db_username" {
  description = "Database master username"
  value       = aws_db_instance.prestashop_mysql.username
  sensitive   = true
}

output "db_security_group_id" {
  description = "RDS security group ID"
  value       = var.vpc_security_group_id
}