# Security Group for PrestaShop Application
resource "aws_security_group" "prestashop_sg" {
  name        = "${var.project_name}-SG"
  description = "Security group for PrestaShop application"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.project_name}-SG"
  }
}

# Inbound SSH Rule
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  count             = var.allowed_ssh_cidr == null ? 0 : 1
  security_group_id = aws_security_group.prestashop_sg.id
  description       = "Allow SSH inbound traffic"

  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
  cidr_ipv4   = var.allowed_ssh_cidr
}

# Inbound HTTP Rule
resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.prestashop_sg.id
  description       = "Allow HTTP inbound traffic"

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
  cidr_ipv4   = "0.0.0.0/0"
}

# Outbound Rule (allow all)
resource "aws_vpc_security_group_egress_rule" "allow_all" {
  security_group_id = aws_security_group.prestashop_sg.id
  description       = "Allow all outbound traffic"

  from_port   = -1
  to_port     = -1
  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"
}

# Security Group for RDS
resource "aws_security_group" "rds_sg" {
  name        = "${var.project_name}-DB-SG"
  description = "Security group for RDS MySQL"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.project_name}-DB-SG"
  }
}

# Inbound MySQL Rule for RDS - allow from VPC
resource "aws_vpc_security_group_ingress_rule" "rds_mysql" {
  security_group_id = aws_security_group.rds_sg.id
  description       = "Allow MySQL inbound traffic from the PrestaShop instance"

  from_port                    = var.db_port
  to_port                      = var.db_port
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.prestashop_sg.id
}

# Outbound Rule for RDS
resource "aws_vpc_security_group_egress_rule" "rds_allow_all" {
  security_group_id = aws_security_group.rds_sg.id
  description       = "Allow all outbound traffic"

  from_port   = -1
  to_port     = -1
  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"
}