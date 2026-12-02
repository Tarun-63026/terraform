resource "aws_instance" "expense" {
  for_each = var.instance_name
  ami = data.aws_ami.ami_info.id
  vpc_security_group_ids = ["sg-036231dd40d4bacea"]
  instance_type = each.value

  tags = merge(
     var.common_tags,
     {
       Name = each.key
       Module = each.key
     }
  )
}
