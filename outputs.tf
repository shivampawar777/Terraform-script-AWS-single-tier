# VPC
output "vpc_id" {
    description = "ID(aws-reference) of this VPC"
    value = module.vpc.vpc-id
}
output "main_route_table_id" {
    description = "default/main route table of VPC"
    value = module.vpc.main-route-table-id
}

# Public subnet
output "public_subnet_id" {
    description = "Reference ID of public subnet"
    value = module.vpc.public-subnet-id
}


# security group
output "ec2_security_group_id" {
    description = "Reference ID of security-group provided for EC2"
    value = module.vpc-security-groups.ec2-security-group-id
}


# EC2 instance
output "ec2_instance_id" {
    description = "Instance-ID of EC2-server"
    value = module.ec2.ec2-instance-id
}
output "ec2_public_ip" {
    description = "Public IP of EC2-server"
    value = module.ec2.ec2-public-ip
}
output "ec2_private_ip" {
    description = "Private IP of EC2-server"
    value = module.ec2.ec2-private-ip
}
output "ec2_key_pair" {
    description = "Key-pair used for EC2-instance"
    value = module.ec2.ec2-key-pair
}
