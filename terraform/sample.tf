terraform {
backend "s3" {
    bucket = "divya-terraform"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }
}
provider "aws" {
    region = var.region
}
resource "aws_instance" "myec2"{
    ami = var.ami
    instance_type = var.instance_type
    key_name = var.key_name
    vpc_security_group_ids = var.vpc_security_group_ids
    availability_zone = var.availability_zone
    tags = var.tags
}

output  "instance_id" {
     value = aws_instance.myec2.id
     description = "the id of instance"
}
output "instance_public_ip" {
    value = aws_instance.myec2.public_ip
    description = "the public ip of instance"
}

variable "instance_type" {
    description = "Type of instance to launch"
    default     = "t3.micro"
}
variable "region" {
    description = "AWS region to deploy resources"
    default     = "ap-south-1"
}
variable "key_name" {
    description = "Name of the key pair to use for the instance"
    default     = "divya-key"
}
variable "vpc_security_group_ids" {
    type        = list(string)
    description = "List of security group IDs to associate with the instance"
    default     = ["sg-0c80ea0e506d67c7e"]
}
variable "availability_zone" {
    description = "Availability zone to launch the instance in"
    default     = "ap-south-1a"
}
variable "ami" {
    description = "AMI ID to use for the instance"
    default     = "ami-088eb9d59b000755d"
}
variable "tags" {
    type = map(string)
    default = {
    Name = "myec2"
    name = "divya"
    department = "Devops"
    project = "terraform"
    }
}
