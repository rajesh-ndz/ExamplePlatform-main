# ===== Environment & Region =====
environment = "stage"
region      = "us-east-1"

# ===== Names / Buckets =====
ec2_ssm_profile_name   = "stage-ec2-ssm-profile"
ec2_ssm_role_name      = "ec2-ssm-role-stage"
tf_state_bucket        = "my-terraform-state-bckt4321"
docker_artifact_bucket = "idlms-website-built-artifact"

# ===== AMI & App =====
ami_id    = "ami-0360c520857e3138f"
app_ports = [3000, 3001]

# ===== VPC Options =====
enable_dns_support   = true
enable_dns_hostnames = true
vpc_name             = "stage-idlms-vpc"
vpc_cidr             = "10.50.0.0/16"

common_tags = {
  Owner       = "IDLMS"
  Project     = "Terraform VPC"
  Environment = "stage"
}

# ===== Gateways =====
internet_gateway_name      = "stage-idlms-igw"
total_nat_gateway_required = 1
eip_for_nat_gateway_name   = "stage-idlms-eip"
nat_gateway_name           = "stage-idlms-ngw"

# ===== Subnets =====
public_subnets = {
  cidrs_blocks            = ["10.50.1.0/24", "10.50.2.0/24"]
  availability_zones      = ["us-east-1a", "us-east-1b"]
  subnets_name_prefix     = "stage-public"
  route_table_name        = "stage-public"
  map_public_ip_on_launch = true
  routes                  = []
}

private_subnets = {
  cidrs_blocks        = ["10.50.10.0/24", "10.50.20.0/24"]
  availability_zones  = ["us-east-1a", "us-east-1b"]
  subnets_name_prefix = "stage-private"
  route_table_name    = "stage-private"
  routes              = []
}

private_lb_subnets = {
  cidrs_blocks        = ["10.50.30.0/26", "10.50.30.64/26"]
  availability_zones  = ["us-east-1a", "us-east-1b"]
  subnets_name_prefix = "stage-lb"
  route_table_name    = "stage-lb"
  routes              = []
}

private_app_subnets = {
  cidrs_blocks        = ["10.50.40.0/22", "10.50.44.0/22"]
  availability_zones  = ["us-east-1a", "us-east-1b"]
  subnets_name_prefix = "stage-app"
  route_table_name    = "stage-app"
  routes              = []
}

private_data_subnets = {
  cidrs_blocks        = ["10.50.60.0/24", "10.50.61.0/24"]
  availability_zones  = ["us-east-1a", "us-east-1b"]
  subnets_name_prefix = "stage-data"
  route_table_name    = "stage-data"
  routes              = []
  is_public           = false
}

private_services_subnets = {
  cidrs_blocks        = ["10.50.254.0/26", "10.50.254.64/26"]
  availability_zones  = ["us-east-1a", "us-east-1b"]
  subnets_name_prefix = "stage-service"
  route_table_name    = "stage-service"
  routes              = []
}

# Optional EC2 tags
ec2_tags = {
  Name = "Backend API IDLMS-stage"
}

instance_type = "t2.micro"
