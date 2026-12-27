terraform{
 backend "s3" {
    bucket = "terraform-state-bucket-aditya"
    key = "terraform/sample.tfstate"
    region = "ap-south-1"
  }  
}

provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "myec2" {
    ami = var.ami
    instance_type = var.instance_type
    key_name = var.key_name
    security_groups = [var.security_group_id]
    tags = var.tags
}

output "instance_id" {
  value = aws_instance.myec2.id
  description = "The ID of the created EC2 instance"
}
output "instance_public_ip" {
  value = aws_instance.myec2.public_ip
  description = "The public IP address of the created EC2 instance"
}
variable "instance_type" {
  type        = string
  description = "Type of instance to create"
  default     = "t3.micro"
}
variable "region" {
 type        = string
  description = "AWS region to deploy resources"
  default     = "ap-south-1"
}
variable "ami" {
  description = "AMI ID for the EC2 instance"
  default     = "ami-0960c2f9139091f16"
}
variable "key_name" {
 type        = string
  description = "Name of the key pair to use for the instance"
  default     = "aditya.key"
}
variable "security_group_id" {
 type        = string
  description = "ID of the security group to associate with the instance"
  default     = "sg-0da4bd374705d3484"
}
variable "tags" {
  default = {
    Name       = "myec2"
    name       = "aditya"
    department = "devops"
    project    = "mars"
  }  
}
