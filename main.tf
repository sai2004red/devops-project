provider "aws" {
  region = "us-east-1"
}

variable "ami" {
  description = "Ubuntu/Amazon Linux AMI ID in us-east-1"
  default     = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS (us-east-1)
}

# Create a security group
resource "aws_security_group" "Linux-SG" {
  name        = "Linux-SG"
  description = "Allow SSH, HTTP, and Jenkins ports"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow ssh"
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow http"
  }
  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow jenkins"
  }

  egress {
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
    protocol    = "-1"
  }

  tags = {
    "Name" = "Linux-SG"
  }
}

# Create an EC2 instance
resource "aws_instance" "Jenkins" {
  ami                    = var.ami
  instance_type          = #Instance-type
  vpc_security_group_ids = [aws_security_group.Linux-SG.id]
  key_name               = #Key-pair
  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y java-17-amazon-corretto-devel git maven wget
              wget -O /etc/yum.repos.d/jenkins.repo https://jenkins.io
              rpm --import https://jenkins.io
              yum install -y jenkins
              systemctl daemon-reload
              systemctl enable --now jenkins
              EOF

  tags = {
    Name = "Jenkins"
  }
}
