# Core identifiers
variable "environment" {
  description = "Environment name (e.g., dev, stage, prod)"
  type        = string
}

variable "region" {
  description = "AWS region (must match AZs below)"
  type        = string
}

# Optional EC2-related identifiers used across stacks
variable "ec2_ssm_profile_name" {
  description = "Name for EC2 SSM instance profile (if used by other stacks)"
  type        = string
}

variable "ec2_ssm_role_name" {
  description = "Name for EC2 SSM role (if used by other stacks)"
  type        = string
}

# Shared state and artifacts
variable "tf_state_bucket" {
  description = "S3 bucket name that stores Terraform remote state"
  type        = string
}
variable "docker_artifact_bucket" {
  description = "S3 bucket for built Docker artifacts (if used by CI/CD)"
  type        = string
}

# AMI and app ports (passed on to compute stacks typically)
variable "ami_id" {
  description = "Base AMI ID (Amazon Linux/Ubuntu) for compute stacks"
  type        = string
}
variable "app_ports" {
  description = "Application ports to allow (if referenced by SG modules)"
  type        = list(number)
}

# VPC flags and naming
variable "enable_dns_support" {
  type    = bool
  default = true
}
variable "enable_dns_hostnames" {
  type    = bool
  default = true
}

variable "vpc_name" {
  description = "Name tag for the VPC"
  type        = string
}
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "common_tags" {
  description = "Common tags applied to network resources"
  type        = map(string)
  default     = {}
}

# IGW / NAT naming & counts
variable "internet_gateway_name" {
  description = "Name tag for Internet Gateway"
  type        = string
}
variable "total_nat_gateway_required" {
  description = "Number of NAT Gateways to create (usually 1 per AZ you need egress for)"
  type        = number
}
variable "eip_for_nat_gateway_name" {
  description = "Prefix for EIP(s) used by NAT Gateway(s)"
  type        = string
}
variable "nat_gateway_name" {
  description = "Name tag prefix for NAT Gateway(s)"
  type        = string
}

# Subnet groups
# Use 'any' for flexibility regardless of exact shape used by your module.
variable "public_subnets" {
  description = "Map for public subnets (cidrs_blocks, availability_zones, subnets_name_prefix, route_table_name, map_public_ip_on_launch, routes)"
  type        = any
}
variable "private_subnets" {
  description = "Map for private subnets (cidrs_blocks, availability_zones, subnets_name_prefix, route_table_name, routes)"
  type        = any
}
variable "private_lb_subnets" {
  description = "Map for private LB subnets"
  type        = any
}
variable "private_app_subnets" {
  description = "Map for private app subnets"
  type        = any
}
variable "private_data_subnets" {
  description = "Map for private data subnets (contains is_public in your example)"
  type        = any
}
variable "private_services_subnets" {
  description = "Map for private services subnets"
  type        = any
}

# Optional defaults for EC2 stack tags
variable "ec2_tags" {
  description = "Tags for EC2 instances (if reused by compute stacks)"
  type        = map(string)
  default     = {}
}

variable "instance_type" {
  description = "Default instance type (if reused)"
  type        = string
  default     = "t2.micro"
}
