
variable "instance_type" {
  type        = string
  description = "Type of instance to create"
  default     = "t3.micro"
}
variable "instance_type" {
  type        = string
  description = "Type of instance to create"
  default     = "t3.micro"
}

variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "ami" {
  description = "AMI ID for the EC2 instance"
  default     = "ami-0960c2f9139091f16"
}

variable "key_name" {
  type        = string
  description = "Name of the key pair to use for the EC2 instance"
  default     = "aditya.key"
}

variable "security_group_id" {
  type        = string
  description = "ID of the security group to associate with the EC2 instance"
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
