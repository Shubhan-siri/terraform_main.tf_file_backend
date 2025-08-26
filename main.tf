# ===============================
# Terraform Configuration for AWS EC2
# ===============================

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.10.0"
    }
  }
  backend "s3" {
    bucket = "demo-bucket-87edd387348d8ffa"
    key    = "backend.tfstate"
    region = "ap-south-1"
    
  }
}


# Configure AWS Provider
provider "aws" {
  region = "ap-south-1"
}

# Create a security group
resource "aws_security_group" "ubuntu_sg" {
  name        = "ubuntu_sg"
  description = "Allow SSH inbound traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # Open to all, for demo purposes
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ubuntu-sg"
  }
}

# Create EC2 instance
resource "aws_instance" "Shubbhan_instance" {
  ami                    = "ami-02d26659fd82cf299"  # Ubuntu 22.04 LTS in us-east-1
  instance_type           = "t3.micro"
  key_name               = "shubhan-key"             # Replace with your key pair name
  vpc_security_group_ids  = [aws_security_group.ubuntu_sg.id]

  tags = {
    Name = "UbuntuInstance"
  }
}
