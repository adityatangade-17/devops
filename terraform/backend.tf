terraform {
  backend "s3" {
    bucket = "terraform-state-bucket-aditya"
    key    = "terraform/sample.tfstate"
    region = "ap-south-1"
  }
}