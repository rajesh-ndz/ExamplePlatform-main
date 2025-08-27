module "params" {
  source = "../../modules/ssm"
  parameters = {
    "/idlms/${var.env}/APP_PORT" = { value = tostring(var.app_port) }
  }
}
