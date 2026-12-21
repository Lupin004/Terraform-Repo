region = "us-east-1"
ami = "ami-03bb220679d2049ac"
instance_type = "t2.micro"


## terraform.tfvars default name is automatically loaded by Terraform the name should be terraform.tfvars
## You can also create environment-specific tfvars files like terraform.dev.tfvars and load them with -var-file option when running Terraform commands


## This is the development environment-specific variables file
## You can create similar files for other environments like dev.tfvars, prod.tfvars and load them with -var-file option when running Terraform commands

# example command : terraform apply -auto-approve -var-file=dev.tfvars