variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Ec2 Instance type we are using for this project"
}

variable "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"
  description = "AMI ID for this instance"
}


variable "ec2_tags" {
  type = map(any)
  default = {
    Name        = "roboshop-common"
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
  type = map(any)
  default = {
    mongodb = {
      instance_type = "t3.micro"
      port_no       = 27017
    },
    redis = {
      instance_type = "t3.micro"
      port_no       = 6379
    },

    mysql = {
      instance_type = "t3.micro"
      port_no       = 3306
    },

    rabbitmq = {
      instance_type = "t3.micro"
      port_no       = 5672
    },
    catalouge = {
      instance_type = "t3.micro"
      port_no       = 8080
    },
    user = {
      instance_type = "t3.micro"
      port_no       = 8080
    },
    cart = {
      instance_type = "t3.micro"
      port_no       = 8080
    },
    shiping = {
      instance_type = "t3.micro"
      port_no       = 8080
    },
    payment = {
      instance_type = "t3.micro"
      port_no       = 8080
    },
    frontend = {
      instance_type = "t3.micro"
      port_no       = 8080
    }
  }

  #["mongodb", "redis", "mysql", "rabbitmq", "catalouge", "user", "cart", "shiping", "payment", "frontend"]

}
variable "zone_id" {
  default = "Z095458721OWTIMSQD9SZ"
}

variable "domain_name" {
  default = "kkaidevops.online"
}