terraform{
     backend "s3" {
    bucket = "terraform-state-bucket-aditya"
    key    = "terraform/sample.tfstate"
    region = "ap-south-1"
    dynamodb_table = "terraform-state-locks"
    encrypt = true
    }
}

module "myvpc"{
    source = "./terraform/vpc"
    vpc-cidr = "var.vpc-cidr"
    public-subnet-cidr ="var.public-subnet-cidr"
    private-subnet-cidr ="var.private-subnet-cidr"
    availability_zones = "var.availability_zones"
    project = "var.project"
    map_public_ip_on_launch = "var.map_public_ip_on_launch"
    route_cidr = "var.route-cidr"
}
module "myec2"{
    source = "/terraform/instance"
    type = "var.type"
    region = "ap-south-1"
    key_name = "mykey"
    ami = "var.ami"
    vpc_security-group_ids = var.security-group-ids
    vpc_id = module.myvpc.vpc.id
    tags = {
            name= "MyEC2Instance"
            }
    }

