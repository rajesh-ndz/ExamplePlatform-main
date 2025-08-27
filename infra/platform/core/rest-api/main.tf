# Read network outputs
data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "idlms-terraform-state-592776312448"
    key    = "platform/core/network/terraform.tfstate"
    region = var.region
  }
}


# Read NLB outputs
data "terraform_remote_state" "nlb" {
  backend = "s3"
  config = {
    bucket = "idlms-terraform-state-592776312448"
    key    = "platform/container/nlb/terraform.tfstate"
    region = var.region
  }
}


# SG for VPC Link ENIs (egress only is fine)
resource "aws_security_group" "vpclink" {
  name        = "${var.env}-apigw-vpclink-sg"
  description = "Security group for API GW VPC Link"
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


module "api" {
  source                     = "../../modules/rest-api"
  name                       = "${var.env}-idlms-api"
  stage_name                 = var.env
  integration_mode           = "vpc_link"
  vpc_link_subnet_ids        = data.terraform_remote_state.network.outputs.private_subnet_ids
  vpc_link_security_group_id = aws_security_group.vpclink.id
  private_integration_uri    = "http://${data.terraform_remote_state.nlb.outputs.nlb_dns}"
}
