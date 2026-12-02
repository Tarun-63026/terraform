variable "image_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
    description = "RHEL-9 AMI ID"
}


variable "instance_type"{
    type = string
    default = "t3.micro"

}

variable "instance_name"{
    type = list
    default = ["db", "backend", "frontend"]
}

