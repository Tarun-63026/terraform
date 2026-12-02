

variable "common_tags"{
    type = map
    default = {
        Project = "Expense"
        Environment = "Dev"
        terraform = "true"
    }
}


variable "instance_name"{
    type = map
    default = {
        db = "t3.small"
        backend = "t3.micro"
        frontend = "t3.micro"
    }
}


variable domain_name {
    type = string
    default = "lukalapu.online"
}

variable zone_id {
    type = string
    default = "Z04137331C2ZH65TW54RE"
}