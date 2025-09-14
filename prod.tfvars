# region
region = ""

# VPC values
vpc-cidr-block = ""
vpc-name = ""

# Public subnet vaules
public-subnet-cidr = ""
public-subnet-availability-zone = ""
public-subnet-name = ""


# This is a Dynamic VPC-security_group, you can modify(add/remove) inbound/outbond rules
# as per project requirements.
ingress-rule = {
    "http" = {
        description = "Allow HTTP"
        from-port   = 80
        to-port     = 80
        protocol    = "tcp"
        cidr-blocks = ["0.0.0.0/0"]
    },
    "ssh" = {
        description = "Allow SSH"
        from-port   = 22
        to-port     = 22
        protocol    = "tcp"
        cidr-blocks = ["0.0.0.0/0"]
    }
    /* modify(add/remove) inbound/outbond rules
    "tcp" = {
        description = "Allow SSH"
        from-port   = 3306
        to-port     = 3306
        protocol    = "tcp"
        cidr-blocks = ["<particular-block>"]
    }*/
}
egress-rule = {
    "All traffic" = {
        from-port   = 0
        to-port     = 0
        protocol    = "-1"
        cidr-blocks = ["0.0.0.0/0"]
    }
}


# EC2 instance values
ec2-ami-id = ""
ec2-instance-type = ""
ec2-instance-name = ""
ec2-key-pair = ""
ec2-root-volume-size = null
ec2-root-volume-type= ""
