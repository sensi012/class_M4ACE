resource "aws_dynamodb_table" "main" {
  name         = "Users"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "UserId"
  range_key    = "RegistrationDate"

  attribute {
    name = "UserId"
    type = "S"
  }

  attribute {
    name = "RegistrationDate"
    type = "S"
  }

  point_in_time_recovery {
    enabled = true
  }
}
