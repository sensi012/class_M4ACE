module "network" {
  source = "./module/network"
}

module "s3" {
  source = "./module/s3"
}

module "cloudfront" {
  source = "./module/cloudfront"
  s3_bucket_id            = module.s3.bucket_id
  s3_regional_domain_name = module.s3.bucket_regional_domain_name
}

module "role" {
  source = "./module/role"
  lambda_policy_arn = module.policy.policy_arn
  dynamodb_table_arn = module.dynamoDB.dynamodb_table_arn
}

module "api" {
  source = "./module/api"
}

module "lambda" {
  source = "./module/lambda"
  lambda_role_arn = module.role.role_arn
}

module "dynamoDB" {
  source = "./module/dynamoDB"
}

module "policy" {
  source = "./module/policy"
    dynamodb_table_arn = module.dynamoDB.dynamodb_table_arn
  cloudfront_arn = var.cloudfront_arn
  bucket_name = module.s3.bucket_id
  bucket_arn  = module.s3.bucket_arn
}