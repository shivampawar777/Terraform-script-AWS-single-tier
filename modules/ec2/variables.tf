# EC2 instance variables
variable "instance_name" {
    type = string
}
variable "ami_id" {
    type = string
}
variable "instance_type" {
    type = string
}
variable "key_pair" {
    type = string
}
variable "public_subnet_id" {
    type = string
}
variable "security_group_id" {
    type = string
}
variable "volume_size" {
    type = number
}
variable "volume_type" {
    type = string
}
