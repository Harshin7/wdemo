terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# AMI Module
module "ami" {
  source = "./modules/ami"
}

# EC2 Module
module "ec2" {
  source = "./modules/ec2"

  ami_id        = module.ami.ami_id
  instance_type = var.instance_type
  instance_name = var.instance_name
}