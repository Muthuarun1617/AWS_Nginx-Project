resource "tls_private_key" "rsa_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "ec2_key" {
  key_name   = "ec2_key"
  public_key = tls_private_key.rsa_key.public_key_openssh
}

resource "local_file" "private_key" {
  content  = tls_private_key.rsa_key.private_key_pem
  filename = "ec2_key.pem"
}

resource "aws_instance" "jump_host" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.public_subnet_1.id
  security_groups = [aws_security_group.jump_sg.id]
  key_name      = aws_key_pair.ec2_key.key_name
  
  tags = { 
    Name = "jump_host" 
    }
}


resource "aws_instance" "ubuntu_server" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.private_subnet.id
  key_name      = aws_key_pair.ec2_key.key_name
  security_groups = [aws_security_group.ubuntu_sg.id]

  user_data = filebase64("${path.module}/nginx_setup.sh")


  tags = { 
    Name = "Ubuntu-Server" 
    }
}


