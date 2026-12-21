variable "region" {
  type = string
}

variable "name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "public_key" {
  type = string
}

variable "ssh_cidrs" {
  type = list(string)
}

variable "http_cidrs" {
  type = list(string)
}

variable "volume_iops" {
  type = number
}

variable "volume_throughput" {
  type = number
}
