module "ecr" {
  source               = "../../modules/ecr"
  name                 = "${var.env}-idlms"
  image_tag_mutability = "IMMUTABLE"
  scan_on_push         = true
  encryption_type      = "AES256"
}
