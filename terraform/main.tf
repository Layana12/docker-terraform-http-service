terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_security_group" "service" {
  name        = "${var.project_name}-sg"
  description = "Allow HTTP and SSH for the portfolio service"

  ingress {
    description = "HTTP"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "service" {
  ami                         = var.ami_id
  instance_type               = "t2.micro"
  vpc_security_group_ids      = [aws_security_group.service.id]
  associate_public_ip_address = true

  user_data = <<-EOF
    #!/bin/bash
    set -eux
    yum update -y
    yum install -y docker
    systemctl enable docker
    systemctl start docker
    docker run -d --restart unless-stopped --name portfolio-http-service -p 8080:8080 \
      -e SERVICE_NAME=portfolio-http-service \
      -e APP_ENV=aws-ec2 \
      -e VERSION=1.0.0 \
      ${var.container_image}
  EOF

  tags = {
    Name = var.project_name
  }
}
