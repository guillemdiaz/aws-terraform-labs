locals {
  name_prefix = "${var.project}-${var.environment}"
}

module "vpc" {
  source = "../modules/vpc"

  name     = local.name_prefix
  vpc_cidr = "10.0.0.0/16"

  tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

module "ec2_security" {
  source = "../modules/security"

  name        = "${var.project}-${var.environment}-ec2"
  description = "Security group for EC2 connectivity test"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = {
    ssh = {
      description = "SSH access restricted to operator IP"
      ip_protocol = "tcp"
      from_port   = 22
      to_port     = 22
      cidr_ipv4   = var.allowed_ssh_cidr
    }
  }

  egress_rules = {
    all_outbound = {
      description = "Allow all outbound IPv4 traffic"
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }

  tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

data "aws_ssm_parameter" "al2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_key_pair" "ec2_test" {
  key_name   = "${var.project}-${var.environment}-ec2-key"
  public_key = file(pathexpand(var.ssh_public_key_path))
}

resource "aws_instance" "connectivity_test" {
  ami                         = nonsensitive(data.aws_ssm_parameter.al2023_ami.value)
  instance_type               = "t3.micro"
  subnet_id                   = module.vpc.public_subnet_ids_by_key["a"]
  vpc_security_group_ids      = [module.ec2_security.security_group_id]
  key_name                    = aws_key_pair.ec2_test.key_name
  associate_public_ip_address = true

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    encrypted   = true
    volume_type = "gp3"
  }

  lifecycle {
    ignore_changes = [ami]
  }

  tags = {
    Name        = "${var.project}-${var.environment}-connectivity-test"
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}