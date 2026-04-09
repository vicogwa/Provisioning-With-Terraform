variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "ami" {
  default = "ami-0c02fb55956c7d316"
}

variable "my_ip" {
  description = "Your IP address for SSH"
}