data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/src"
  output_path = "${path.module}/outputs/lambda_function.zip"
}

resource "aws_lambda_function" "my_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  function_name    = "my-terraform-python-lambda"
  role             =  var.lambda_role_arn
  runtime          = "python3.12"
  handler          = "index.handler"

  timeout          = 10
  memory_size      = 128
}
