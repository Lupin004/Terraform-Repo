module "dev" {
    
  source = "../Day-9-module"

  region = "us-east-1"
  ami = "ami-03bb220679d2049ac"
  instance_type = "t2.micro"
}