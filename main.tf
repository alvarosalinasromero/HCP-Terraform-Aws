terraform {
    cloud {
        organization = "alvaro-project"
        hostname = "app.terraform.io"
        workspaces {
            name = "HCP-Terraform-Aws"
        }
    }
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

provider "aws" {
   alias = "west2"
   region = "eu-west-2"
}
provider "aws" {
   alias = "west3"
   region = "eu-west-3"
}

# locals {
#   // providers es un mapa que asocia cada entorno con su proveedor correspondiente
#   // "default" usa el proveedor por defecto (eu-west-1)
#   // "west1" usa el proveedor con alias "west1" (eu-west-2)
#   // "west3" usa el proveedor con alias "west3" (eu-west-3)
#   providers = {
#     "default" = aws
#     "west1"   = aws.west1
#     "west3"   = aws.west3
#   }
# }

resource "aws_s3_bucket" "my_bucket" {
  bucket = "bucket-alvarosa-234149823"
  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket" "west2" {
  provider = aws.west2
  bucket = "bucket-alvarosa-234149823-west2"
  tags = {
    Name        = "My bucket"
    Environment = "west2"
  }
}

resource "aws_s3_bucket" "west3" {
  provider = aws.west3
  bucket = "bucket-alvarosa-234149823"
  tags = {
    Name        = "My bucket"
    Environment = "west3"
  }
}


output "name" {
   value = aws_s3_bucket.my_bucket.*.bucket
}