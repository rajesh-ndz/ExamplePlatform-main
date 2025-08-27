resource "aws_s3_bucket" "this" {
  for_each      = var.buckets
  bucket        = each.key
  force_destroy = try(each.value.force_destroy, false)
  tags          = try(each.value.tags, {})
}


resource "aws_s3_bucket_versioning" "this" {
  for_each = var.buckets
  bucket   = aws_s3_bucket.this[each.key].id
  versioning_configuration { status = (try(each.value.versioning, true) ? "Enabled" : "Suspended") }
}


resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  for_each = var.buckets
  bucket   = aws_s3_bucket.this[each.key].id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = try(each.value.kms_key_arn, null) == null ? "AES256" : "aws:kms"
      kms_master_key_id = try(each.value.kms_key_arn, null)
    }
  }
}



resource "aws_s3_bucket_public_access_block" "this" {
  for_each                = var.buckets
  bucket                  = aws_s3_bucket.this[each.key].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


resource "aws_s3_bucket_lifecycle_configuration" "this" {
  for_each = var.buckets
  bucket   = aws_s3_bucket.this[each.key].id
  rule {
    id     = "expire-old"
    status = "Enabled"
    expiration { days = try(each.value.lifecycle_days, 90) }
  }
}
