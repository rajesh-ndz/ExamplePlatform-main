# Network outputs
data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "idlms-terraform-state-592776312448"
    key    = "platform/core/network/terraform.tfstate"
    region = var.region
  }
}


# Security group for app
resource "aws_security_group" "app" {
  name        = "${var.env}-app-sg"
  description = "Allow inbound app port"
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id


  ingress {
    description = "App port"
    from_port   = var.app_port
    to_port     = var.app_port
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"] # tighten later to only NLB sources
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


# SSM role + instance profile
resource "aws_iam_role" "ssm_role" {
  name = "${var.env}-ec2-ssm-role"
  assume_role_policy = jsonencode({
    Version   = "2012-10-17",
    Statement = [{ Effect = "Allow", Principal = { Service = "ec2.amazonaws.com" }, Action = "sts:AssumeRole" }]
  })
}


resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}


resource "aws_iam_instance_profile" "ssm_profile" {
  name = "${var.env}-ec2-ssm-profile"
  role = aws_iam_role.ssm_role.name
}


# Optional: install Docker and run your container on app_port
locals {
  user_data = <<-EOT
#!/bin/bash
apt-get update -y || yum update -y
command -v docker || (curl -fsSL https://get.docker.com | bash)
systemctl enable docker && systemctl start docker
docker run -d -p ${var.app_port}:${var.app_port} --name idlms ghcr.io/your/image:latest
EOT
}


module "ec2" {
  source               = "../../modules/ec2"
  name                 = "${var.env}-idlms-ec2"
  ami_id               = var.ami_id
  instance_type        = var.instance_type
  subnet_id            = data.terraform_remote_state.network.outputs.private_subnet_ids[0]
  security_group_ids   = [aws_security_group.app.id]
  iam_instance_profile = aws_iam_instance_profile.ssm_profile.name
  key_name             = var.key_name
  user_data            = local.user_data
  tags                 = var.tags
}
