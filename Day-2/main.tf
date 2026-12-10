resource "aws_vpc" "name" {
cidr_block = var.cidr
tags = {
    Name = var.name
}  
}
resource "aws_subnet" "dev" {
    vpc_id = aws_vpc.name.id
    cidr_block = "10.0.0.0/25"
}