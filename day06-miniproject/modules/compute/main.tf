provider "aws" {
    region = var.region
  
}


resource "aws_instance" "compute" {
    ami = var.ami_id
    instance_type = var.instance_type
    subnet_id = var.subnet_id
    vpc_security_group_ids = [var.security_group_id]

    user_data = file("${path.root}/nginx.sh")
    
    tags = {
        Name = "Terraform-EC2-Instance-Day06"
    }
  
}