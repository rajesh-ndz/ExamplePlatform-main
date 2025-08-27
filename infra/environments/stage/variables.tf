# Global / environment
variable "region" {
  description = "AWS region to deploy into (e.g., us-east-1)"
  type        = string
}

variable "env" {
  description = "Short environment code (e.g., dev, stage, prod)"
  type        = string
}

variable "env_name" {
  description = "Environment name used by network (usually same as env)"
  type        = string
}

# Network
variable "vpc_name" {
  description = "VPC name for tagging"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block, e.g., 10.0.0.0/16"
  type        = string
}

variable "availability_zones" {
  description = "List of AZs; provide at least 4 for the current subnet layout"
  type        = list(string)
}

# Optional global tags
variable "global_tags" {
  description = "Global tags applied where supported"
  type        = map(string)
  default     = {}
}

# Compute (EC2)
variable "ami_id" {
  description = "AMI ID for EC2 host (Amazon Linux/Ubuntu, region-specific)"
  type        = string
}

# ──────────────────────────────────────────────────────────────
# NOTE: The following *old/single-AZ* inputs are NOT used by your
# current environment main.tf (you use locals.subnets instead).
# If any legacy module still references them, uncomment and pass.
# ──────────────────────────────────────────────────────────────
# variable "public_subnet_cidr"  { type = string }
# variable "private_subnet_cidr" { type = string }
# variable "availability_zone"   { type = string }
