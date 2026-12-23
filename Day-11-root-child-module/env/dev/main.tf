module "Instance" {
    source = "../../module/compute"
    ami_id = "ami-03bb220679d2049ac"
    instance_type = "t3.micro"
    
  
}
module "Network" {
    source = "../../module/network"
    vpc_cidr = "10.0.0.0/16"
    subnet_cidr = "10.0.1.0/24"
    availability_zone = "us-east-1a"
  
}