variable "project_name" {
  type    = string
  default = "starttech"
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_1_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "public_subnet_2_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

variable "private_subnet_1_cidr" {
  type    = string
  default = "10.0.3.0/24"
}

variable "private_subnet_2_cidr" {
  type    = string
  default = "10.0.4.0/24"
}
variable "cluster_name" {
  type    = string
  default = "starttech-cluster"
}

variable "cluster_version" {
  type    = string
  default = "1.33"
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}