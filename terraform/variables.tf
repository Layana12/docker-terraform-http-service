variable "aws_region" {
  description = "AWS region for the EC2 instance"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name prefix for cloud resources"
  type        = string
  default     = "portfolio-http-service"
}

variable "ami_id" {
  description = "Amazon Linux 2 AMI ID for your selected region"
  type        = string
}

variable "ssh_cidr" {
  description = "Your public IP in CIDR format, for example 203.0.113.10/32"
  type        = string
  default     = "0.0.0.0/0"
}

variable "container_image" {
  description = "Docker image to run on EC2, for example docker.io/yourname/portfolio-http-service:1.0.0"
  type        = string
}
