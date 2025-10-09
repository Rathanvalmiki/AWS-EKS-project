resource "aws_instance" "test" {
    ami = "ami-02d26659fd82cf299"
    instance_type = "t2.micro"


    tags ={
        name = "terraform-example"
    }
  
}

resource "aws_vpc" "example" {
    cidr_block = "10.0.0.0/16"

  
}

resource "aws_subnet" "example" {
    vpc_id = aws_vpc.example.id
    cidr_block = "10.0.1.0/24"
    
}

# creating S3 bucket for terraform state file

resource "aws_s3_bucket" "tf_state" {
  bucket = "my-terraform-state-bucket-0143" # Change to a unique bucket name

  versioning {
    enabled = true
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
  }
}
}

# creating DynamoDB table for state locking

resource "aws_dynamodb_table" "tf_lock" {
  name         = "terraform-lock-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
  
}
output "aws_instance_id" {
  value = aws_instance.test.id
  
}

