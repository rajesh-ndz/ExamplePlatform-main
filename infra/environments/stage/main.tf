provider "aws" {
  region = var.region
}

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

locals {
  subnets = {
    private_1 = {
      cidr_block        = "10.0.5.0/24"
      availability_zone = var.availability_zones[0]
      type              = "private"
    }
    private_2 = {
      cidr_block        = "10.0.6.0/24"
      availability_zone = var.availability_zones[1]
      type              = "private"
    }
    public_1 = {
      cidr_block        = "10.0.7.0/24"
      availability_zone = var.availability_zones[2]
      type              = "public"
    }
    public_2 = {
      cidr_block        = "10.0.8.0/24"
      availability_zone = var.availability_zones[3]
      type              = "public"
    }
  }
}

module "network" {
  source = "../../platform/core/network"

  # Required by your module
  env_name            = var.environment
  vpc_name            = var.vpc_name
  region              = var.region
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = [local.subnets.public_1.cidr_block, local.subnets.public_2.cidr_block]
  private_subnet_cidr = [local.subnets.private_1.cidr_block, local.subnets.private_2.cidr_block]
  availability_zone   = [for s in local.subnets : s.availability_zone]
  subnets             = local.subnets
}

# # Outputs
# output "vpc_id" {
#   value = module.network.vpc_id
# }

# output "public_subnet_ids" {
#   value = module.network.public_subnet_ids
# }

# output "private_subnet_ids" {
#   value = module.network.private_subnet_ids
# }

# output "internet_gateway_id" {
#   value = module.network.internet_gateway_id
# }

# output "public_route_table_id" {
#   value = module.network.public_route_table_id
# }

# output "nat_gateway_ids" {
#   value = module.network.nat_gateway_ids
# }
