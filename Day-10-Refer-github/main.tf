module "SDE" {
    source = "github.com/Lupin004/Terraform-Repo/Day-9-module"
    region = "us-east-1"
    instance_type = "t2.medium"
    ami = "ami-03bb220679d2049ac"
  
}