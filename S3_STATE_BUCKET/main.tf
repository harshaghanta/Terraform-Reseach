provider "aws" {
  region                      = "us-east-1"
  s3_use_path_style           = true
}

resource "aws_s3_bucket" "s3_bucket" {
  bucket = "my-terraform-state-bucket"
}