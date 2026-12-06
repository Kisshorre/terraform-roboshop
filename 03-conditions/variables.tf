variable "instance_type" {
  type = string
  default = "t3.micro"
  description = "Ec2 Instance type we are using for this project"
}

variable "ami_id" {
  type = string
  default = "ami-0055977a6e828a4f4"
  description = "AMI ID for this instance"
}


variable "ec2_tags" {
  type = map
  default = {
    Name = "roboshop-conditions"
    project = "roboshop"
    environment = "dev"
    terraform = "true"
    component = "roboshop"
  }
  
}

variable "cidr" {
  type = list
  default = ["0.0.0.0/0"]
}

variable "from_port" {
  type = number
  default = 0
}

variable "environment" {
  default = "prod"
}