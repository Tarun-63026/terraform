# resource <resource-type> <resource-name>
resource "aws_security_group" "allow_ssh" {
   name = "allow_ssh"
   description = "allowing SSH access"

   ingress {
     from_port   = var.allow_ssh
     to_port     = var.allow_ssh
     protocol    = var.protocol
     cidr_blocks = var.allow_cidr
    }

   egress {
     from_port        = 0 # 0 to 0 allows all protocols
     to_port          = 0
     protocol         = "-1"
     cidr_blocks      = var.allow_cidr
    }

    tags = {
        Name = "allow_ssh"
        CreatedBy = "Tarun"
    } 
}

# resource <resource-type> <resource-name>
resource "aws_instance" "db" {
  ami = var.image_id
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  instance_type= var.instance_type

  tags = var.tags
}
