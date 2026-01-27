terraform {
  required_version = ">= 1.0"

  backend "s3" {
    bucket = "terraform-assignment-1"
    key    = "cicd/terraform.tfstate"
    region = "us-east-1"
    encrypt = true
  }
}

provider "aws" {
  region = var.aws_region
}
