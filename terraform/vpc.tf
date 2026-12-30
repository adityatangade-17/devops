resource "aws_vpc" "my_vpc" {
  cidr_block = "var.vpc-cidr"
  tags = {
    Name = "my-vpc"
  }
}
resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "var.public-subnet-cidr"
  availability_zone = "var.availability_zones[0]"
  map_public_ip_on_launch = true
  tags = {
    Name = "my-subnet"
  }
}
resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "var.private-subnet-cidr"
  availability_zone = "var.availability_zones[1]"
  tags = {
    Name = "my-private-subnet"
  }
}
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "my-igw"
  }
}

resource "aws_default_route_table" "default_route_table" {
  
  route = {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my_igw.id
  }

  tags = {
    Name = "default-route-table"
  } 
}
resource "aws_route_table_association" "public_subnet_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_default_route_table.default_route_table.id
}

resource "aws_instance" "myec2" {
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [var.security_group_id]
  tags                   = var.tags
  subnet_id              = aws_subnet.public_subnet.id
}