variable "image_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
    description = "RHEL-9 AMI ID"
}


variable "instance_type"{
    type = string
    default = "t3.micro"

}

variable "tags"{
    type = map
    default = {
        Project = "Expense"
        Environment = "Dev"
        Module = "DB"
        Name = "DB"
    }
}


variable "allow_ssh" {
    type = string
    default = "22"
}

variable "protocol" {
    type = string
    default = "tcp"
}

variable "allow_cidr" {
    type = list
    default = ["0.0.0.0/0"]
}