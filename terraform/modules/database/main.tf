data "aws_rds_engine_version" "mysql" {
  engine                 = "mysql"
  parameter_group_family = "mysql8.0"
  latest                 = true
}

# RDS Subnet Group
resource "aws_db_subnet_group" "main" {
  name        = "${var.project_name}-db-sng"
  description = "Subnet group for ${var.project_name} RDS MySQL instance"
  subnet_ids  = var.db_subnet_ids

  tags = {
    Name = "${var.project_name}-DB-SNG"
  }
}

# RDS Parameter Group for MySQL
resource "aws_db_parameter_group" "mysql" {
  name        = "${var.project_name}-db-pg"
  family      = data.aws_rds_engine_version.mysql.parameter_group_family
  description = "PrestaShop MySQL parameter group"

  tags = {
    Name = "${var.project_name}-DB-PG"
  }
}

# RDS MySQL Instance
resource "aws_db_instance" "prestashop_mysql" {
  identifier             = "${var.project_name}-db"
  allocated_storage      = var.db_allocated_storage
  storage_type           = "gp3"
  engine                 = "mysql"
  engine_version         = data.aws_rds_engine_version.mysql.version
  instance_class         = var.db_instance_class
  db_name                = var.db_name
  username               = var.db_username
  password               = var.db_password
  port                   = 3306
  db_subnet_group_name   = aws_db_subnet_group.main.name
  parameter_group_name   = aws_db_parameter_group.mysql.name
  vpc_security_group_ids = [var.vpc_security_group_id]
  multi_az               = var.db_multi_az
  publicly_accessible    = var.db_publicly_accessible
  skip_final_snapshot    = var.db_skip_final_snapshot
  deletion_protection    = var.db_deletion_protection

  enabled_cloudwatch_logs_exports = ["error", "slowquery"]

  tags = {
    Name = "${var.project_name}-DB"
  }

  depends_on = [aws_db_subnet_group.main, aws_db_parameter_group.mysql]
}