resource "aws_instance" "dev" {
ami = "ami-03bb220679d2049ac"
instance_type = "t2.micro"
provider = aws.lupin-dev #calling the dev provider defined with alias veera-dev
  
}

resource "aws_instance" "default" {
ami = "ami-03bb220679d2049ac"
instance_type = "t2.micro"
provider = aws.lupin-default #calling the default provider defined with alias veera-default
  
}