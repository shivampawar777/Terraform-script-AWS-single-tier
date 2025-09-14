# VPC
resource "aws_vpc" "vpc-main" {
    cidr_block = var.vpc-cidr

    tags = {
        Name = var.vpc-name
    }
}

# Public subnet
resource "aws_subnet" "public_subnet" {
    vpc_id                  = aws_vpc.vpc-main.id
    cidr_block              = var.public-cidr
    availability_zone       = var.public-az
    map_public_ip_on_launch = true

    tags = {
        Name = var.public-name
    }
}

# internet gateway
resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.vpc-main.id
}

# Main route table
resource "aws_route_table" "main-rt" {
    vpc_id = aws_vpc.vpc-main.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }
}

# route table association with subnet
resource "aws_route_table_association" "rta" {
    subnet_id = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.main-rt.id
}
