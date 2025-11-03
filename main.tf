terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"  # Ajusta la región según sea necesario
}

resource "random_id" "file_suffix" {
  byte_length = 4
}

resource "local_file" "public_ip_file" {
  content  = aws_instance.web_server.public_ip
  filename = "/workspace/public_ip_${random_id.file_suffix.hex}.txt"
}