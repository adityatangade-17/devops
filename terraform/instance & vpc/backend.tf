terraform {
  backend "s3" {
    bucket = "terraform-state-bucket-aditya"
    key    = "terraform/sample.tfstate"
    region = "ap-south-1"
    dynamodb_table = "terraform-state-locks"
    encrypt = true
  }
}

resource "aws_dynamodb_table" "terraform_locks" {
  name         = "terraform-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}