variable "buckets" {
  description = "Map of bucket_name => config"
  type = map(object({
    versioning     = optional(bool, true)
    lifecycle_days = optional(number, 90)
    force_destroy  = optional(bool, false)
    kms_key_arn    = optional(string)
    tags           = optional(map(string), {})
  }))
}

