variable "instances" {
  type = list(string)
  default = [
    "mongodb",
    "frontend",
    "redis",
    "cart",
    "payment",
    "shipping",
    "mysql",
    "rabbitmq",
    "catalogue"
  ]
}

variable "ami_id" {
  type    = string
  default = "ami-0c02fb55956c7d316" # change if needed for your region
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "sg_name" {
  type    = string
  default = "allow_tls"
}

variable "sg_description" {
  type    = string
  default = "Allow all traffic"
}

variable "sg_from_port" {
  type    = number
  default = 0
}

variable "sg_to_port" {
  type    = number
  default = 65535
}

variable "cidr_blocks" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "sg_tags" {
  type = map(string)
  default = {
    Name = "allow_tls"
  }
}