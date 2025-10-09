provider "aws" {
  region = "ap-south-1"
}

terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket-0143" # Change to your unique bucket name
    key            = "path/to/my/terraform.tfstate"      # Change to your desired state file path
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table"               # Change to your DynamoDB table name
    encrypt        = true
  }
}

