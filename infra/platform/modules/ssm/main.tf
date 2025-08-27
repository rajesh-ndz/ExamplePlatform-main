resource "aws_ssm_parameter" "this" {
  for_each  = var.parameters
  name      = each.key
  value     = each.value.value
  type      = try(each.value.type, "SecureString")
  tier      = try(each.value.tier, "Standard")
  key_id    = try(each.value.kms_key_id, null)
  overwrite = true
  tags      = try(each.value.tags, {})
}
