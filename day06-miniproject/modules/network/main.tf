provider "aws" {
  region = var.region
}


resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "Day06-MainVPC"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr
  map_public_ip_on_launch = true
  tags = {
    Name = "Day06-PublicSubnet"
  }
}


resource "aws_security_group" "sg-allow-ssh-http" {
  name        = "Day06-ComputeSG"
  description = "Security group to allow SSH and HTTP access"
  vpc_id      = aws_vpc.main.id

  # Allow SSH and HTTP inbound traffic
  dynamic "ingress" {
    for_each = var.allowed_ports
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"] # allow from anywhere
    }
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"] # allow to anywhere
  }

  tags = {
    Name = "Day06-sg-allow-ssh-http"
  }
}


# Internet Gateway
resource "aws_internet_gateway" "igw-main" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "Day06-InternetGateway"
  }
}

# Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "Day06-PublicRouteTable"
  }
}

# Route to Internet Gateway
resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw-main.id
}

# Associate Route Table with Public Subnet
resource aws_route_table_association "public_rt_assoc" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public_rt.id
}
