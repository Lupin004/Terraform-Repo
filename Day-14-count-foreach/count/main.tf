variable "name" {
    type = list(string)
    default = ["dev", "test", "prod"]
  
}

resource "aws_instance" "name" {
  ami = "ami-03bb220679d2049ac"
  instance_type = "t2.micro"
  #count = 2
  count = length(var.name)

  tags = {
    #Name = "dev-${count.index}"
    Name = var.name[count.index]
  }
}