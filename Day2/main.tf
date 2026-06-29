provider "aws" {
  alias = "us-east-1"
  region = "us-east-1"
}

provider "aws" {
  alias = "us-east-2"
  region = "us-east-2"
}

resource "aws_instance" "example1" {
  provider      = aws.us-east-1
  ami           = var.default_ami
  instance_type = var.default_instance_type

  tags = {
    Name = "ExampleInstance1"
  }
}

resource "aws_instance" "example2" {
  provider      = aws.us-east-2
  ami           = var.default_ami
  instance_type = var.default_instance_type

  tags = {
    Name = "ExampleInstance2"
  }
}

variable "default_instance_type" {
    description = "The default instance type for AWS instances"
    type        = string
    default     = "t2.micro"
  
}

variable "default_ami" {
    description = "The default AMI ID for AWS instances"
    type        = string
    default     = "ami-0c55b159cbfafe1f0"
}

output "public_ip_1" {
    description = "The public IP address of the AWS instance"
    value       = aws_instance.example1.public_ip
}


output "public_ip_2" {
    description = "The public IP address of the AWS instance"
    value       = aws_instance.example2.public_ip
}