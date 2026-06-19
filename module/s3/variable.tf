variable "bucket_name" {
  description = "The name of the S3 bucket"
  default     = "mebucketie12345"
  type        = string
}

variable "bucket_domain_name" {
  description = "Domain name for the S3 bucket"
  type        = string
  default     = "aws_s3_bucket.var.bucket_name.bucket_domain_name"
}