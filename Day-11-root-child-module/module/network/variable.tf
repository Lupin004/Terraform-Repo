# VPC CIDR
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = ""
}

# Subnet CIDR
variable "subnet_cidr" {
  description = "CIDR block for Subnet"
  type        = string
  default     = ""
}

# Availability Zone
variable "availability_zone" {
  description = "Availability Zone for Subnet"
  type        = string
  default     = ""
}