module "s3" {
  source = "../../modules/s3"
  buckets = {
    "${var.env}-artifacts" = { versioning = true, lifecycle_days = 180 }
    "${var.env}-logs"      = { versioning = true, lifecycle_days = 365 }
  }
}
