
resource "aws_vpc" "dev-vpc" {
    cidr_block = "10.0.0.0/24"

    tags = {
        Name = "dev-vpc"
    }
}

resource "aws_subnet" "dev-pub-1" {
    cidr_block = "10.0.0.0/24"
    vpc_id = aws_vpc.dev-vpc.id

    tags = {
        Name = "dev-subnet-1"
    }
}