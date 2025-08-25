resource "aws_security_group" "jump_sg" {
  name        = "jump_sg"
  description = "Jump Host Security Group"
  vpc_id      = aws_vpc.vpc.id

  tags = { 
    Name = "jump_sg" 
    }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_ip] 
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

}

resource "aws_security_group" "ubuntu_sg" {
  name        = "ubuntu_sg"
  description = "Ubuntu Server Security Group"
  vpc_id      = aws_vpc.vpc.id

  tags = { 
    Name = "ubuntu_sg" 
    }

  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.jump_sg.id]
  }

   ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }
  

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

}

resource "aws_security_group" "alb_sg" {
  name        = "alb_sg"
  description = "Application Load Balancer Security Group"
  vpc_id      = aws_vpc.vpc.id

  tags = { 
    Name = "alb_sg" 
    }

  ingress {
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

}


