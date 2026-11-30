# EC2 Key Pair
resource "tls_private_key" "ec2" {
  algorithm = "ED25519"
}

resource "aws_key_pair" "ec2" {
  key_name   = "${var.project_name}-KEY"
  public_key = tls_private_key.ec2.public_key_openssh

  tags = {
    Name = "${var.project_name}-KEY"
  }
}

# Store private key locally (for use with Ansible)
resource "local_sensitive_file" "ec2_private_key" {
  filename        = pathexpand(var.ssh_private_key_path)
  content         = tls_private_key.ec2.private_key_openssh
  file_permission = "0400"

  depends_on = [aws_key_pair.ec2]
}

# Latest Ubuntu 22.04 LTS AMI - using AWS Systems Manager Parameter
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# EC2 Instance for PrestaShop
resource "aws_instance" "prestashop" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_ids[0]
  vpc_security_group_ids      = [var.security_group_id]
  key_name                    = aws_key_pair.ec2.key_name
  associate_public_ip_address = true

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 30
    delete_on_termination = true
  }

  user_data = file("${path.module}/user_data.sh")

  tags = {
    Name = "${var.project_name}-Web-Server"
    Role = "prestashop"
  }
}
