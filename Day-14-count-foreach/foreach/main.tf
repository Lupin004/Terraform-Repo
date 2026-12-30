variable "name" {
    type = list(string)
    default = ["dev", "prod"]
  
}

resource "aws_instance" "name" {
    ami           = "ami-00be561c77abfcb70"
    instance_type = "t2.micro"
    for_each = toset(var.name)

    tags = {
        Name = each.key
    }
  
}