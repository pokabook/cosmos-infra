variable "region" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "port" {
  type = number
}

variable "peers" {
  type = map(string)
}
