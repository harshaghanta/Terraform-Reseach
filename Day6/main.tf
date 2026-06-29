provider "aws" {
  region = "us-east-1"
}

variable "ami_value" {
  description = "The AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type_value" {
  description = "The instance type for the EC2 instance"
  type        = map(string)
  default = {
    "dev"  = "t2.micro"
    "prod" = "t2.large"
  }
}

module "ec2_instance" {
  source = "./modules/ec2_instance"
  ami_value           = var.ami_value
  instance_type_value = lookup(var.instance_type_value, terraform.workspace, "t2.micro")  # Default to "t2.micro" if "dev" key is not found
}