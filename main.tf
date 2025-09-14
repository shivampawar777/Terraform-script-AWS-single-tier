# module for VPC
module "vpc" {
    source = "./modules/vpc"

    # VPC values
    vpc-cidr = var.vpc-cidr-block
    vpc-name = var.vpc-name
    
    # Public subnet vaules
    public-cidr = var.public-subnet-cidr
    public-az = var.public-subnet-availability-zone
    public-name = var.public-subnet-name
}

# module for VPC security groups
module "vpc-security-groups" {
    source = "./modules/vpc-security-groups"
    vpc_id = module.vpc.vpc-id
    ingress_rule = {
        for key, value in var.ingress-rule : key => {
            description = value.description
            from_port = value.from-port
            to_port = value.to-port
            protocol = value.protocol
            cidr_blocks = value.cidr-blocks
        }
    }
    egress_rule = {
        for key, value in var.egress-rule : key => {
            from_port = value.from-port
            to_port = value.to-port
            protocol = value.protocol
            cidr_blocks = value.cidr-blocks
        }
    }
}

module "ec2" {
    source = "./modules/ec2"
    ami_id = var.ec2-ami-id
    instance_type = var.ec2-instance-type
    instance_name = var.ec2-instance-name
    key_pair = var.ec2-key-pair
    public_subnet_id = module.vpc.public-subnet-id
    security_group_id = module.vpc-security-groups.ec2-security-group-id
    volume_size = var.ec2-root-volume-size
    volume_type = var.ec2-root-volume-type
}
