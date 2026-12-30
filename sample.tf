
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
  count                  = 2
  ami                    = var.ami2
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [var.security_group_id]
  tags                   = var.tags

}

resource "aws_instance" "myec2-3" {
  ami                    = data.aws_ami.myami.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = aws_security_group.my_security_group.id
  tags                   = var.tags
  depends_on             = [aws_security_group.my_security_group]
}

resource "aws_security_group" "my_security_group" {
  name        = "my_security_group"
  description = "Security group for my EC2 instance"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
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