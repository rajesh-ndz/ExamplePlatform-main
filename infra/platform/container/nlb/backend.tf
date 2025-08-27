# terraform {
#   backend "s3" {
#     encrypt = true
#   }
# }

terraform {
  backend "s3" {
    bucket  = "idlms-terraform-state-592776312448"
    key     = "platform/core/s3/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
