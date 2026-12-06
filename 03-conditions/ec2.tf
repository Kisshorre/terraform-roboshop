resource "aws_instance" "conditions" {
    instance_type = var.environment == "dev" ? "t3.mirco" : "t3.medium"
    ami = var.ami_id
    vpc_security_group_ids = [aws_security_group.conditions.id]

    tags = var.ec2_tags
}

resource "aws_security_group" "conditions" {
  name = "conditions"
  description = "Security group details"

  ingress {
    from_port        = var.from_port
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = var.cidr
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port        = var.from_port
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = var.cidr
    ipv6_cidr_blocks = ["::/0"]
  }


}