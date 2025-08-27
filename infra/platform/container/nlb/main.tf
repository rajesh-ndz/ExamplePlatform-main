# Network outputs
data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "idlms-terraform-state-592776312448"
    key    = "platform/core/network/terraform.tfstate"
    region = var.region
  }
}


# Compute outputs (get the EC2 private IP)
data "terraform_remote_state" "compute" {
  backend = "s3"
  config = {
    bucket = "idlms-terraform-state-592776312448"
    key    = "platform/container/compute/terraform.tfstate"
    region = var.region
  }
}


module "nlb" {
  source      = "../../modules/nlb"
  name        = "${var.env}-idlms-nlb"
  internal    = true
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id
  subnets     = data.terraform_remote_state.network.outputs.private_subnet_ids
  target_port = var.target_port
  target_ips  = [data.terraform_remote_state.compute.outputs.app_private_ip]
  tags        = { Environment = var.env }
}
