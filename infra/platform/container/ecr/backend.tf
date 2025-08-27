terraform {
  backend "s3" {
    bucket  = "idlms-terraform-state-592776312448"
    key     = "platform/container/ecr/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
    # dynamodb_table = "terraform-locks"  # optional, if you create a lock table
  }
}
