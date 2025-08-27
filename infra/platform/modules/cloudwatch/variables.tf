variable "log_groups" {
  type    = list(string)
  default = []
}
variable "retention_days" {
  type    = number
  default = 7
}
