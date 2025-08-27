module "logs" {
  source         = "../../modules/cloudwatch"
  log_groups     = ["/platform/${var.env}/nlb", "/platform/${var.env}/app"]
  retention_days = 7
}
