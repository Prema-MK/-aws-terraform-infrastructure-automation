variable "vpc_cidr" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "public_subnet_cidrs" {
  type = list(string)
}

variable "admin_ip" {
  description = "Administrator public IP address with CIDR notation"
  type        = string
}