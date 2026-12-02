# resource <resource-type> <resource-name>
resource "aws_instance" "expense" {
  count = length(var.instance_name)
  ami = local.ami_id
  vpc_security_group_ids = [local.sg_id]
  instance_type = local.instance_type[count.index]

  tags = merge(
     var.common_tags,
     {
       Name = var.instance_name[count.index]
     }
  )
}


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

