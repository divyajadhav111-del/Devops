provider "aws" {
    region = "ap-south-1"
}
resource "aws_instance" "myec2"{
    ami = "ami-088eb9d59b000755d"
    instance_type = "t3.micro"
    key_name = "divya-key"
    vpc_security_group_ids = ["sg-0c80ea0e506d67c7e"]
    availability_zone = "ap-south-1a"
    tags = {
        Name = "myec2instance"
        name = "divya"
        department = "devops"
        project = "terraform"
    }
}