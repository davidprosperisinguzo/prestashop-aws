output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.prestashop.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.prestashop.public_ip
}

output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.prestashop.private_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.prestashop.public_dns
}

output "ssh_private_key_path" {
  description = "Path to the generated SSH private key"
  value       = var.ssh_private_key_path
  sensitive   = true
}

output "ssh_key_name" {
  description = "SSH key pair name"
  value       = aws_key_pair.ec2.key_name
}