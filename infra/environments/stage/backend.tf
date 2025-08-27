terraform {
  backend "s3" {
    bucket  = "idlms-terraform-state-592776312448"
    key     = "environments/stage/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}
