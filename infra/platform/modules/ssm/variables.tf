variable "parameters" {
  description = "Map of name => { value, type, tier, kms_key_id, tags }"
  type = map(object({
    value      = string
    type       = optional(string, "SecureString")
    tier       = optional(string, "Standard")
    kms_key_id = optional(string)
    tags       = optional(map(string), {})
  }))
}
