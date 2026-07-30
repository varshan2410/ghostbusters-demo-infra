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

  default_tags {
    tags = {
      Environment = "non-production"
      ManagedBy   = "Terraform"
      Project     = "ghostbusters-demo"
      GhostBustersRepository = "varshan2410/ghostbusters-demo-infra"
    }
  }
}

data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "demo_nonprod" {
  name        = "ghostbusters-demo-nonprod-sg"
  description = "No-ingress, no-egress security group for the GhostBusters non-production demo"
  vpc_id      = data.aws_vpc.default.id

  # No ingress rules: the demo instance accepts no network connections.
  ingress = []

  # No egress rules: this workload has no network dependency.
  egress = []

  tags = {
    Name = "ghostbusters-demo-nonprod-sg"
  }
}

resource "aws_instance" "demo_nonprod" {
  ami                         = var.ami_id
  instance_type               = "t3.micro"
  associate_public_ip_address = false
  vpc_security_group_ids      = [aws_security_group.demo_nonprod.id]

  tags = {
    Name                         = "ghostbusters-demo-nonprod-ec2"
    GhostBustersTerraformAddress = "aws_instance.demo_nonprod"
  }

  volume_tags = {
    Name                         = "ghostbusters-demo-nonprod-root-ebs"
    GhostBustersTerraformAddress = "aws_instance.demo_nonprod"
  }
}
