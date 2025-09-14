# EC2 instance
output "ec2-instance-id" {
    value = aws_instance.test_instance.id
}
output "ec2-public-ip" {
    value = aws_instance.test_instance.public_ip
}
output "ec2-private-ip" {
    value = aws_instance.test_instance.private_ip
}
output "ec2-key-pair" {
    value = aws_instance.test_instance.key_name
}
