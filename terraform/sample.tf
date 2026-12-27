provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "myec2" {
  ami           = "ami-0960c2f9139091f16"
  instance_type = "t3.micro"
  key_name      = "aditya"

  vpc_security_group_ids = ["sg-0da4bd374705d3484"]

  tags = {
    Name       = "myec2"
    name       = "aditya"
    department = "devops"
    project    = "mars"
  }
}
