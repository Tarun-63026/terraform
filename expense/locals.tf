locals {
    ami_id        = "ami-0055977a6e828a4f4"
    sg_id         = "sg-036231dd40d4bacea"
    instance_type = [
    for name in var.instance_name : name == "db" ? "t3.small" : "t3.micro"
  ]
}