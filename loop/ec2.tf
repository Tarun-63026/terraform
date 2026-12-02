# resource <resource-type> <resource-name>
resource "aws_instance" "db" {
    count = length(var.instance_name)
  ami = var.image_id
  instance_type= var.instance_name[count.index] == "db" ? "t3.small" : "t3.micro"

  tags = {
    Name = var.instance_name[count.index]
  }
}