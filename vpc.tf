resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_support = true
  enable_dns_hostnames = true

  tags = { 
    Name = "my-vpc" 
    }
}

resource "aws_internet_gateway" "internet_gw" {
  vpc_id = aws_vpc.vpc.id

  tags = { 
    Name = "internet_gw" 
    }
}


resource "aws_subnet" "public_subnet_1" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.public_subnet_1_cidr
  map_public_ip_on_launch = true
  availability_zone = var.public_subnet_1_az

  tags = { 
    Name = "public_subnet_1" 
    }
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.public_subnet_2_cidr
  map_public_ip_on_launch = true
  availability_zone = var.public_subnet_2_az

  tags = { 
    Name = "public_subnet_2" 
    }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.internet_gw.id
  }

  tags = { 
    Name = "public_rt" 
    }
}


resource "aws_subnet" "private_subnet" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = var.private_subnet_cidr
  availability_zone = var.public_subnet_1_az

  tags = { 
    Name = "private_subnet" 
    }
}

resource "aws_route_table_association" "public_subnet_1_assoc" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_subnet_2_assoc" {
  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = { 
    Name = "nat_eip" 
    }
}

resource "aws_nat_gateway" "nat_gw" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_subnet_1.id
  
  tags = { 
    Name = "nat_gw" 
    }
}

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.nat_gw.id
  }
  
}

resource "aws_route_table_association" "pvrt_assoc" {
  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_rt.id
  
}

# Security Groups.................
#resource "aws_security_group" "jump_sg" {
  #vpc_id = aws_vpc.vpc.id
  #ingress {
    #from_port = 22
   # to_port = 22
    #protocol = "tcp"
  #  cidr_blocks = [var.allowed_ssh_ip]
  #}
  #egress {
    #from_port = 0
    #to_port = 0
    #protocol = "-1"
   # cidr_blocks = ["0.0.0.0/0"]
  #}
 # tags = { Name = "jump_sg" }
#}


#resource "aws_security_group" "jump_sg" {
  #vpc_id      = aws_vpc.vpc.id
  # Allow SSH from known IP (Replace x.x.x.x/32 with your IP)
  #ingress {
    #from_port   = 22
   # to_port     = 22
   # protocol    = "tcp"
   # cidr_blocks = [var.allowed_ssh_ip]
  #}
  # Allow SSH to Ubuntu Server (Private Subnet)
  #egress {
    #from_port       = 22
    #to_port         = 22
   # protocol        = "tcp"
   # security_groups = [aws_security_group.ubuntu_sg.id]
  #}
  # Allow all outbound traffic
  #egress {
    #from_port   = 0
    #to_port     = 0
   # protocol    = "-1"
  #  cidr_blocks = ["0.0.0.0/0"]
 # }
 # tags = { Name = "jump_sg" }
#}


#resource "aws_security_group" "ubuntu_sg" {
  #vpc_id = aws_vpc.vpc.id
  #ingress {
    #from_port = 80
    #to_port = 80
    #protocol = "tcp"
   # security_groups = [aws_security_group.alb_sg.id]
  #}
  #ingress {
    #from_port = 22
    #to_port = 22
    #protocol = "tcp"
   # security_groups = [aws_security_group.jump_sg.id]
  #}
  #egress {
    #from_port = 0
    #to_port = 0
    #protocol = "-1"
   # cidr_blocks = ["0.0.0.0/0"]
  #}
 # tags = { Name = "ubuntu_sg" }
#}

#resource "aws_security_group" "ubuntu_sg" {
 # vpc_id      = aws_vpc.vpc.id
  ## Allow SSH only from the Jump Host
  #ingress {
   # from_port       = 22
    #to_port         = 22
    #protocol        = "tcp"
    #security_groups = [aws_security_group.jump_sg.id]
  #}
  # Allow HTTP (Port 80) only from ALB
  #ingress {
   # from_port       = 80
    #to_port         = 80
    #protocol        = "tcp"
    #security_groups = [aws_security_group.alb_sg.id]
  #}
  # Allow all outbound traffic
  #egress {
   # from_port   = 0
    #to_port     = 0
    #protocol    = "-1"
    #cidr_blocks = ["0.0.0.0/0"]
  #}
  #tags = { Name = "ubuntu_sg" }
#}


#resource "aws_security_group" "ubuntu_sg" {
 # name        = "ubuntu-sg"
  #description = "Allow traffic from ALB"
  #vpc_id      = aws_vpc.vpc.id

  #ingress {
   # from_port   = 80
   # to_port     = 80
    #protocol    = "tcp"
    #security_groups = [aws_security_group.alb_sg.id]
  #}

  #egress {
   # from_port   = 0
    #to_port     = 0
    #protocol    = "-1"
    #cidr_blocks = ["0.0.0.0/0"]
  #}
#}

#resource "aws_security_group" "alb_sg" {
  #vpc_id = aws_vpc.vpc.id
  #ingress {
    #from_port   = 80
    #to_port     = 80
    #protocol    = "tcp"
   # cidr_blocks = ["0.0.0.0/0"] 
  #}
  #egress {
    #from_port   = 0
    #to_port     = 0
    #protocol    = "-1"
   # cidr_blocks = ["0.0.0.0/0"]
  #}
 # tags = { Name = "alb_sg" }
#}

#resource "aws_security_group" "alb_sg" {
  #vpc_id      = aws_vpc.vpc.id
  # Allow HTTP from the Internet
  #ingress {
    #from_port   = 80
    #to_port     = 80
    #protocol    = "tcp"
   # cidr_blocks = ["0.0.0.0/0"]
  #}
  # Allow outbound HTTP traffic to Ubuntu server
  #egress {
    #from_port       = 80
    #to_port         = 80
   # protocol        = "tcp"
   # security_groups = [aws_security_group.ubuntu_sg.id]
  #}
  # Allow all other outbound traffic
  #egress {
    #from_port   = 0
    #to_port     = 0
    #protocol    = "-1"
   # cidr_blocks = ["0.0.0.0/0"]
  #}
 # tags = { Name = "alb_sg" }
#}


