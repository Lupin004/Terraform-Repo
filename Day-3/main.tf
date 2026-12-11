## VPC ##
resource "aws_vpc" "dev" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "dev-vpc"
    } 
}

## Subnet ##
resource "aws_subnet" "dev-1" {
    cidr_block = "10.0.0.0/24"
    vpc_id = aws_vpc.dev.id
    availability_zone = "us-east-1a"
    tags = {
      Name = "dev-subnet-public"
    }
}

resource "aws_subnet" "dev-2" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.dev.id
    availability_zone = "us-east-1b"
    tags = {
      Name = "dev-subnet-private"
    }
}

## IGW ##
resource "aws_internet_gateway" "dev" {
    vpc_id = aws_vpc.dev.id
  
}

## Route Table ##
resource "aws_route_table" "dev" {
    vpc_id = aws_vpc.dev.id
    route  {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.dev.id
    }
}

## Subnet Association ##
resource "aws_route_table_association" "dev" {
    route_table_id = aws_route_table.dev.id
    subnet_id = aws_subnet.dev-1.id
}

## Elastic IP ##
resource "aws_eip" "dev" {
    domain = "vpc"
  
}

## Nat Gateway ##
resource "aws_nat_gateway" "pvt_network" {
    allocation_id = aws_eip.dev.id
    subnet_id = aws_subnet.dev-1.id
    tags = {
        Name = "dev-nat-gateway"
    }
    depends_on = [ aws_internet_gateway.dev ]
  
}

## creation of pvt RT ##
resource "aws_route_table" "pvt-rt" {
    vpc_id = aws_vpc.dev.id
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.pvt_network.id
    }
  
}
## Subnet Association ## 
resource "aws_route_table_association" "pvt-association" {
    route_table_id = aws_route_table.pvt-rt.id
    subnet_id = aws_subnet.dev-2.id
  
}

## Security Group ##
resource "aws_security_group" "sg" {
  name        = "custom-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.dev.id

  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"
    #ipv4_cidr_blocks = ["192.168.0.0/16"]
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" #any protocol
    cidr_blocks = ["0.0.0.0/0"]
  }
}

## Server Creation ##
resource "aws_instance" "Bastion" {
    ami = "ami-00be561c77abfcb70"
    instance_type = "t3.micro"
    subnet_id = aws_subnet.dev-1.id
    vpc_security_group_ids = [aws_security_group.sg.id]
  
}

resource "aws_instance" "Server" {
    ami = "ami-00be561c77abfcb70"
    instance_type = "t3.micro"
    subnet_id = aws_subnet.dev-2.id
    vpc_security_group_ids = [aws_security_group.sg.id]
  
}