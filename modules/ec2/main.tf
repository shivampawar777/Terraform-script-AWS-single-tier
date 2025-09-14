# EC2 instance
resource "aws_instance" "test_instance" {
    ami = var.ami_id
    instance_type = var.instance_type
    subnet_id = var.public_subnet_id
    key_name = var.key_pair
    vpc_security_group_ids = [var.security_group_id]

    root_block_device {
        volume_size = var.volume_size
        volume_type = var.volume_type
    }

    tags = {
        Name = var.instance_name
    }
}

