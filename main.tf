terraform {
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

resource "aws_instance" "demo_nonprod" {
  ami           = var.ami_id
  instance_type = "t3.large"

  tags = {
    Name        = "ghostbusters-demo-nonprod"
    Environment = "non-production"
    Owner       = "platform-team"
    ManagedBy   = "terraform"
  }
}
