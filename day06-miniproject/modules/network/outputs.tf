output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}

output "security_group_id" {
  value = aws_security_group.sg-allow-ssh-http.id
}


# for testing purposes, we can also output the internet gateway ID
output "internet_gateway_id" {
  value = aws_internet_gateway.igw-main.id
}
