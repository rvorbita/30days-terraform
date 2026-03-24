# Variables for Network Module
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  default     = "10.0.0.0/16"

}
# Variables for Public Subnet Module
variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
  default     = "10.0.0.0/24"

}

# Variables for Region 
variable "region" {
  description = "AWS region"
  default     = "ap-southeast-1"

}

# Variable for allowed ports in security group
variable "allowed_ports" {
  description = "List of ports to allow in security group"
  type        = list(number)
  default     = [22, 80] # Allow SSH and HTTP by default
}