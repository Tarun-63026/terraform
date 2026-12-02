# resource <resource-type> <resource-name>
resource "aws_security_group" "allow_ssh" {
   name = "allow_ssh"
   description = "allowing SSH access"

   ingress {
     from_port   = 22
     to_port     = 22
     protocol    = "tcp"
     cidr_blocks = ["0.0.0.0/0"]
    }

   egress {
     from_port        = 0 # 0 to 0 allows all protocols
     to_port          = 0
     protocol         = "-1"
     cidr_blocks      = ["0.0.0.0/0"]
    }

    tags = {
        Name = "allow_ssh"
        CreatedBy = "Tarun"
    } 
}

# resource <resource-type> <resource-name>
resource "aws_instance" "db" {
  ami = "ami-0055977a6e828a4f4"
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  instance_type= "t3.micro"

  tags = {
    Name = "db"
  }
}
