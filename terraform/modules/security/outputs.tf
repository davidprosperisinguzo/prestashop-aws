output "prestashop_sg_id" {
  description = "Security group ID for PrestaShop application"
  value       = aws_security_group.prestashop_sg.id
}

output "rds_sg_id" {
  description = "Security group ID for RDS"
  value       = aws_security_group.rds_sg.id
}