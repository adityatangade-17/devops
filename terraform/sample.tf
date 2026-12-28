
resource "aws_instance" "myec2" {
  count                  = 2
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [var.security_group_id]
  tags                   = var.tags
  availability_zone      = local.availability_zones
}


resource "aws_instance" "myec2-2" {
  ami                    = data.aws_ami.myami.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [data.aws_security_group.my_security_group.id]
  tags                   = var.tags

}
data "aws_ami" "myami" {
  most_recent = true
  owners      = ["self"] 
  filter {
    name   = "name"
    values = ["spiderman-*"]
  }
}
data "aws_security_group" "my_security_group" {
  filter {
    name   = "group-name"
    values = ["default"]
  }
}