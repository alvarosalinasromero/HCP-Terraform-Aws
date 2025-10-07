terraform {
    cloud {
        organization = "alvaro-project"
        hostname = "app.terraform.io"

        workspaces {
            name = "aws"
        }
    }
    required_version = ">= 1.10.0"
    required_providers {
        aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
        }
    }
}

provider "aws" {
   region = "eu-west-1"
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "bucket-alvarosa-2341498"
  tags = {
    Name        = "My bucket"
    Environment = "eu-west-1"
  }
}