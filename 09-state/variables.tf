variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Ec2 Instance type we are using for this project"
}

# variable "ami_id" {
#   type        = string
#   default     = "ami-0055977a6e828a4f4"
#   description = "AMI ID for this instance"
# }



variable "ec2_tags" {
  type = map(any)
  default = {
    Name        = "roboshop-state-demo"
    project     = "roboshop"
    environment = "dev"
    terraform   = "true"
    component   = "roboshop"
  }

}

variable "cidr" {
  type    = list(any)
  default = ["0.0.0.0/0"]
}

variable "from_port" {
  type    = number
  default = 0
}

variable "environment" {
  default = "dev"
}

variable "project" {
  default = "roboshop"
}

variable "instances" {
  type    = list(any)
  default = ["mongodb", "redis", "mysql", "rabbitmq", "catalouge", "user", "cart", "shiping", "payment", "frontend"]

}
variable "zone_id" {
  default = "Z095458721OWTIMSQD9SZ"
}

variable "domain_name" {
  default = "kkaidevops.online"
}