variable "ami_id" {
    description = "The AMI ID for the EC2 instance"
    type        = string
    default     = "ami-0be9cb9f67c8dabd6" # AMI ID for AMZ linux 2 in ap-southeast-1
  
}

variable "instance_type" {
    description = "The instance type for the EC2 instance"
    type        = string
    default     = "t3.micro"
  
}

variable "subnet_id" {
    description = "The subnet ID for the EC2 instance"
    type        = string
    default     = "" # Set this to the actual subnet ID after creating the network module
}

variable "security_group_id" {
    description = "The security group ID for the EC2 instance"
    type        = string
    default     = "" # Set this to the actual security group ID after creating the network module
  
}

variable "region" {
    description = "The region where resources will be created"
    type        = string
    default     = "ap-southeast-1"
  
}

variable "user_data" {
    description = "The user data script to initialize the EC2 instance"
    type        = string
    default     = ""

}