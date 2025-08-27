provider "aws" {
  region = var.region
}

locals {
  # Requires at least 4 AZs provided via var.availability_zones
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

  # Core identifiers
  vpc_name = var.vpc_name
  region   = var.region
  env_name = var.env_name

  # Primary inputs (new pattern)
  vpc_cidr = var.vpc_cidr
  # availability_zones = var.availability_zones
  subnets = local.subnets

  # Legacy-required single-value inputs (to satisfy current module interface)
  public_subnet_cidr  = local.subnets.public_1.cidr_block
  private_subnet_cidr = local.subnets.private_1.cidr_block
  availability_zone   = local.subnets.private_1.availability_zone

  # global_tags = var.global_tags
}

# # ── Pass-through outputs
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



# # ===== Shared (core) stacks =====
# module "core_s3" {
#   source = "../../platform/core/s3"
#   region = var.region
#   env    = var.env
# }

# module "core_cloudwatch" {
#   source = "../../platform/core/cloudwatch"
#   region = var.region
#   env    = var.env
# }

# module "core_ssm" {
#   source   = "../../platform/core/ssm"
#   region   = var.region
#   env      = var.env
#   app_port = 8080
# }

# # ===== Container stacks =====
# module "container_ecr" {
#   source = "../../platform/container/ecr"
#   region = var.region
#   env    = var.env
# }

# module "container_compute" {
#   source        = "../../platform/container/compute"
#   region        = var.region
#   env           = var.env
#   ami_id        = var.ami_id
#   instance_type = "t3.micro"
#   app_port      = 8080
# }

# module "container_nlb" {
#   source      = "../../platform/container/nlb"
#   region      = var.region
#   env         = var.env
#   target_port = 8080
# }

# # ===== API Gateway front door =====
# module "core_rest_api" {
#   source = "../../platform/core/rest-api"
#   region = var.region
#   env    = var.env
# }
