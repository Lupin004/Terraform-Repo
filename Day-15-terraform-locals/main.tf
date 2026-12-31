

locals {
    instance_type = "t3.micro"
    ami_id = "ami-03bb220679d2049ac"
    instance_name = "example-instance"
    
}



resource "aws_instance" "example" {
  ami           = local.ami_id
  instance_type = local.instance_type

  tags = {
    Name = local.instance_name
  }
}







# locals {
#   environment = terraform.workspace

#   instance_type = {
#     dev  = "t3.micro"
#     test = "t3.small"
    
#   }

#   ami_id = {
#     dev  = "ami-00be561c77abfcb70"
#     test = "ami-00be561c77abfcb70"
#   }
# }

# resource "aws_instance" "example" {
#   ami           = local.ami_id[local.environment]
#   instance_type = local.instance_type[local.environment]

#   tags = {
#     Environment = local.environment
#   }
# }