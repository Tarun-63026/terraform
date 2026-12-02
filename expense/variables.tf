

variable "common_tags"{
    type = map
    default = {
        Project = "Expense"
        Environment = "Dev"
        terraform = "true"
    }
}


variable "instance_name"{
    type = list
    default = ["db", "backend", "frontend"]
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


variable domain_name {
    type = string
    default = "lukalapu.online"
}

variable zone_id {
    type = string
    default = "Z04137331C2ZH65TW54RE"
}