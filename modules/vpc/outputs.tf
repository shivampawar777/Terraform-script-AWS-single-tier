# VPC details
output "vpc-id" {
    value = aws_vpc.vpc-main.id
}
output "main-route-table-id" {
    value = aws_route_table.main-rt.id
}

# Public subnet
output "public-subnet-id" {
    value = aws_subnet.public_subnet.id
}
