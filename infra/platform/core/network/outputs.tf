# VPC
output "vpc_id" {
  value = module.vpc.vpc_id
}

# Subnet IDs (single public + single private → wrap each in a list)
output "public_subnet_ids" {
  description = "List of IDs for public subnets"
  value       = [module.public_subnet.subnet_id]
}

output "private_subnet_ids" {
  description = "List of IDs for private subnets"
  value       = [module.private_subnet.subnet_id]
}

# Internet Gateway ID
output "internet_gateway_id" {
  description = "ID of the internet gateway attached to the VPC"
  value       = module.internet_gateway.internet_gateway_id
}

# Route Table ID for Public Subnets
output "public_route_table_id" {
  description = "Route table ID for the public subnets"
  value       = module.public_route_table.route_table_id
}

# NAT Gateway IDs (module output is already a list → don't wrap again)
output "nat_gateway_ids" {
  description = "List of NAT Gateway IDs created in the public subnets"
  value       = module.nat_gateway.nat_gateway_ids
}

# Security Group IDs
output "security_group_ids" {
  description = "List of security group IDs created for the network"
  value       = module.security_groups.security_group_ids
}

# Subnet CIDRs
# Prefer module outputs if your vpc module exposes them:
# output "public_subnet_cidrs"  { value = module.vpc.public_subnet_cidrs }
# output "private_subnet_cidrs" { value = module.vpc.private_subnet_cidrs }

# If you truly pass CIDRs in as variables, keep these (ensure variables exist):
# output "public_subnet_cidrs"  { value = var.public_subnet_cidrs }
# output "private_subnet_cidrs" { value = var.private_subnet_cidrs }
