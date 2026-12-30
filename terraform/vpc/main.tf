resource "aws_vpc" "my_vpc" {
  cidr_block = "var.vpc-cidr"
  tags = {
    Name = "${var.project}-vpc"
  }
}
resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = var.public-subnet-cidr
  availability_zone = var.availability_zones
  map_public_ip_on_launch = var.map_public_ip_on_launch
  tags = {
    Name = "my-subnet"
  }
}
resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "var.private-subnet-cidr"
  availability_zone = "var.availability_zones[1]"
  tags = {
    Name = "${var.project}-private-subnet"
  }
}
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "${var.project}-igw"
  }
}

resource "aws_default_route_table" "default_route_table" {
  
  route = {
    cidr_block = var.route-cidr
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
