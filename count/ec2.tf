resource "aws_instance" "Terraform" {
  count = length(var.instances)

  ami           = var.ami_id
  instance_type = var.environment == "dev" ? "t3.micro" : "t3.small"

  vpc_security_group_ids = [aws_security_group.allow_tls.id]

  tags = {
    Name    = var.instances[count.index]
    project = "roboshop"
  }
}

resource "aws_security_group" "allow_tls" {
  name        = var.sg_name
  description = var.sg_description

  # Allow ALL inbound traffic
  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  # Allow ALL outbound traffic
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = var.sg_tags
}