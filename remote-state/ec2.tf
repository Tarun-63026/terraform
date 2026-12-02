# resource <resource-type> <resource-name>
resource "aws_instance" "db" {
  ami = "ami-0055977a6e828a4f4"
  vpc_security_group_ids = ["sg-036231dd40d4bacea"]
  instance_type= "t3.micro"

  tags = {
    Name = "db"
  }
}