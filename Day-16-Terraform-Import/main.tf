resource "aws_instance" "name" {
    ami = "ami-03bb220679d2049ac"
    instance_type = "t3.micro"

    tags = {
        Name = "dev"
    }
}

resource "aws_s3_bucket" "name" {
    bucket = "lupin-bucket-nit-east"
}

resource "aws_s3_bucket_versioning" "name" {
  bucket = aws_s3_bucket.name.id
  versioning_configuration {
    status = "Suspended"
  }
}