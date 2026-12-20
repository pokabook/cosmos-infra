variable "region" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "peers" {
  type = map(string)
}
