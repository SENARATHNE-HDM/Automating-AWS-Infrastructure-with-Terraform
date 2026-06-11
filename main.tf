# 1. Terraform සහ AWS සන්නිවේදනය සඳහා ප්‍රකාශ කිරීම
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# 2. අපි වැඩ කරන AWS Region එක (උදා: US East - N. Virginia)
provider "aws" {
  region = "us-east-1"
  

}

# 3. Security Group එකක් සෑදීම (SSH සහ HTTP traffic ඇතුලට ගන්න)
resource "aws_security_group" "web_sg" {
  name        = "devops-intern-sg"
  description = "Allow SSH and HTTP access"

  # Port 22 (SSH) ලැප්ටොප් එකෙන් සර්වර් එකට ලොග් වෙන්න
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Port 80 (HTTP) වෙබ් අඩවියක් රන් කලොත් බලන්න
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # සර්වර් එකේ සිට පිටතට ඉන්ටර්නෙට් එකට යාමට දීම (Outbound)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 4. EC2 Instance එකක් (Cloud Virtual Server) සෑදීම
resource "aws_instance" "my_server" {
  ami                    = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS නිල AMI අංකය (us-east-1 සඳහා)
  instance_type          = "t3.micro"              # Free Tier එකට අයිති සර්වර් වර්ගය
  vpc_security_group_ids = [aws_security_group.web_sg.id] # උඩින් හදපු SG එක සම්බන්ධ කිරීම

  tags = {
    Name = "DevOps-SRE-Intern-Server"
  }
}

# 5. S3 Bucket එකක් (Cloud Storage) සෑදීම
resource "aws_s3_bucket" "my_bucket" {
  bucket = "dewmie-devops-project-bucket-2026" # වැදගත්: මේ නම ලෝකෙටම අද්විතීය (Unique) විය යුතුයි. කැමති නමක් දෙන්න.

  tags = {
    Name        = "DevOps-Storage-Bucket"
    Environment = "Dev"
  }
}

