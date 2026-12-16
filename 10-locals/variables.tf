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


variable "project" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}
variable "ec2_tags" {
  default = {
    Name = "roboshop-dev"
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