variable "name" {
  type = string
}

variable "internal" {
  type    = bool
  default = true
}

variable "vpc_id" {
  type = string
}

variable "subnets" {
  type = list(string)
}

variable "target_port" {
  type = number
}

variable "target_ips" {
  type    = list(string)
  default = []
}

variable "listener_protocol" {
  type    = string
  default = "TCP"
}

variable "health_protocol" {
  type    = string
  default = "TCP"
}

variable "tags" {
  type    = map(string)
  default = {}
}
