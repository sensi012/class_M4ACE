resource "aws_s3_bucket_policy" "frontend_cloudfront" {
  bucket = "S3-${var.bucket_name}"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowCloudFrontOAC"
        Effect = "Allow"
        Principal = {
          Service = "cloudfront.amazonaws.com"
        }
        Action   = "s3:GetObject"
        Resource = "${var.bucket_arn}/*"
        Condition = {
          StringEquals = {
            "AWS:SourceArn" = var.cloudfront_arn
          }
        }
      }
    ]
  })
}

resource "aws_iam_policy" "lambda_dynamodb" {
  name   = "lambda-dynamodb-policy"
  policy = jsonencode({
    Statement = [{
      Action   = ["dynamodb:*"]
      Effect   = "Allow"
    }]
  })
}