output "vpc_id" {
  description = "VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = try(module.network.public_subnet_ids, [])
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = try(module.network.private_subnet_ids, [])
}

output "lb_subnet_ids" {
  description = "LB subnet IDs"
  value       = try(module.network.lb_subnet_ids, [])
}

output "app_subnet_ids" {
  description = "App subnet IDs"
  value       = try(module.network.app_subnet_ids, [])
}

output "data_subnet_ids" {
  description = "Data subnet IDs"
  value       = try(module.network.data_subnet_ids, [])
}

output "services_subnet_ids" {
  description = "Service subnet IDs"
  value       = try(module.network.services_subnet_ids, [])
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = try(module.network.internet_gateway_id, null)
}

output "nat_gateway_ids" {
  description = "NAT Gateway IDs"
  value       = try(module.network.nat_gateway_ids, [])
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = try(module.network.public_route_table_id, null)
}

output "private_route_table_ids" {
  description = "Private route table IDs"
  value       = try(module.network.private_route_table_ids, [])
}
