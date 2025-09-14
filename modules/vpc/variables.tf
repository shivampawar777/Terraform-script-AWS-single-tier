# VPC variables
variable "vpc-cidr" {
    type = string
}
variable "vpc-name" {
    type = string
}

# Public subnet variables
variable "public-cidr" {
    type = string
}
variable "public-az" {
    type = string
}
variable "public-name" {
    type = string
}
