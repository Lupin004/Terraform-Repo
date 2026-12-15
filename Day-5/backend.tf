terraform {
  backend "s3" {
    bucket = "my-bucket-services-lupin"
    key    = "terraform.tfstate"
    region = "us-east-1"
  }
}
