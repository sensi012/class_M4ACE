variable "dynamodb_table_arn" {
  type        = string
  description = "The ARN of the DynamoDB table"
}

variable "cloudfront_arn" {
  description = "The ARN of the CloudFront distribution"
  type        = string
}

variable "bucket_name" {
  type = string
}

variable "bucket_arn" {
  type = string
}