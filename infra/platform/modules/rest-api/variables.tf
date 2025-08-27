variable "name" {
  type = string
}

variable "stage_name" {
  type    = string
  default = "prod"
}

variable "integration_mode" {
  type = string

  validation {
    condition     = contains(["lambda", "vpc_link"], var.integration_mode)
    error_message = "integration_mode must be 'lambda' or 'vpc_link'"
  }
}

# Lambda mode
variable "lambda_arn" {
  type    = string
  default = null
}

# VPC Link mode (HTTP API v2 requires subnet & SG for the link, and an HTTP URI inside the VPC)
variable "vpc_link_subnet_ids" {
  type    = list(string)
  default = []
}

variable "vpc_link_security_group_id" {
  type    = string
  default = null
}

variable "private_integration_uri" {
  type    = string
  default = null
  # Example: "http://internal-nlb-xxxx.elb.us-east-1.amazonaws.com:8080"
}
