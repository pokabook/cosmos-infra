variable "name" {
  type    = string
  default = "cosmos"
}

variable "nodes" {
  type = map(string)
  default = {
    val-1 = "ap-northeast-2"
    val-2 = "ap-northeast-1"
    val-3 = "ap-northeast-3"
    val-4 = "ap-southeast-1"
  }
}

variable "vpc_cidrs" {
  type = map(string)
  default = {
    ap-northeast-2 = "10.10.0.0/16"
    ap-northeast-1 = "10.11.0.0/16"
    ap-northeast-3 = "10.12.0.0/16"
    ap-southeast-1 = "10.13.0.0/16"
  }
}

variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/cosmos.pub"
}

variable "volume_iops" {
  type    = number
  default = 3000
}

variable "volume_throughput" {
  type    = number
  default = 125
}
