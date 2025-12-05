provider "aws" {
  region     = var.region # Change this to your desired region
  access_key = var.access_key
  secret_key = var.secret_key
}

terraform {
  backend "s3" {
    bucket  = "terraform-state-demo-15" # Change this to your S3 bucket name
    key     = "terraform.tfstate"
    region  = "us-east-2"
    encrypt = true
  }
}

resource "aws_s3_bucket" "bucket" {
  bucket = "${lower(var.bucket_name)}-${lower(var.environment)}-${replace(timestamp(), "/[^0-9]/", "")}"
  region = var.region

  tags = {
    Name        = "${var.bucket_name}-bucket"
    Environment = var.environment
  }
}