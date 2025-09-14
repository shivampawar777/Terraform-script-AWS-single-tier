# region
variable "region" {
    description = "Name for default VPC"
    type = string
    default = "us-east-1"
}

# VPC variables
variable "vpc-cidr-block" {
    description = "CIDR block for default VPC"
    type = string
    default = "10.0.0.0/28"
}
variable "vpc-name" {
    description = "Name for default VPC"
    type = string
    default = "Test-VPC"
}

# Public subnet variables
variable "public-subnet-cidr" {
    description = "CIDR block for Public subnet"
    type = string
    default = "10.0.0.0/28"
}
variable "public-subnet-availability-zone" {
    description = "Public subnet AZ"
    type = string
    default = ""
}
variable "public-subnet-name" {
    description = "Name for Public subnet"
    type = string
    default = "Public Subnet(Test-VPC)"
}

# Security group variables
variable "ingress-rule" {
    description = "Inbound rule for security group"
    type = map(object({
        description = string
        from-port   = number
        to-port     = number
        protocol    = string
        cidr-blocks = list(string)
    }))
}
variable "egress-rule" {
    description = "Outbound rule for security group"
    type = map(object({
        from-port   = number
        to-port     = number
        protocol    = string
        cidr-blocks = list(string)
    }))
}

# EC2 instance variables
variable "ec2-ami-id" {
    description = "AMI-ID for EC2-server"
    type = string
    default = "ami-0360c520857e3138f"
}
variable "ec2-instance-type" {
    description = "Type of instance for EC2-server"
    type = string
    default = "t2.micro"
}
variable "ec2-instance-name" {
    description = "Type of instance for EC2-server"
    type = string
    default = "Test-Server"
}
variable "ec2-key-pair" {
    description = "Key-pair for EC2-server"
    type = string
    default = ""
}
variable "ec2-root-volume-size" {
    description = "root volume size for EC2-server"
    type = number
    default = 8
}
variable "ec2-root-volume-type" {
    description = "root volume type for EC2-server"
    type = string
    default = "gp3"
}
