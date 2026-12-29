


### common cidr different ports 
resource "aws_security_group" "example" {
  name        = "example-sg"
  description = "Example security group"
  vpc_id      = "vpc-0c09a812993212d02" # Replace with your VPC ID

  ingress = [
    
    for port in [22, 80, 443, 8080, 9000, 3000, 8082, 8081, 3306, 5000, 3369] : {
      description      = "inbound rules"
      from_port        = port
      to_port          = port
      protocol         = "tcp"
      cidr_blocks      = ["0.0.0.0/0"]
      ipv6_cidr_blocks = []
      prefix_list_ids  = []
      security_groups  = []
      self             = false
    }
  ]


 egress = [
  {
    description      = "outbound rules"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = []
    prefix_list_ids  = []
    security_groups  = []
    self             = false
  }
]
}

## example-2 Keep port as constent and pass multiple CIDR

## example-3 Keep individual port for individual CIDR