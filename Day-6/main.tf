
resource "aws_vpc" "name" {
cidr_block = "10.0.0.0/16"
tags = {
    Name = "test"
}
}
resource "aws_subnet" "name" {
    vpc_id = aws_vpc.name.id
    cidr_block = "10.0.0.0/25"
}
resource "aws_s3_bucket" "name" {
  bucket = "lupin-nit-testing"
}
resource "aws_sns_topic" "name" {
  name = "test-topic"
}

resource "aws_subnet" "name-2" {
    vpc_id = aws_vpc.name.id
    cidr_block = "10.0.1.0/25"
}

resource "aws_instance" "name-3" {
    ami           = "ami-0b371e9137cb26847" # Replace with a valid AMI ID for your region
    instance_type = "t2.medium"
    subnet_id     = aws_subnet.name-2.id
}
resource "aws_s3_bucket" "name-2" {
  bucket = "lupin-nit-testing-dev-enviroment"
}
resource "aws_s3_bucket" "name-3" {
  bucket = "lupin-nit-dev-enviroment"
}