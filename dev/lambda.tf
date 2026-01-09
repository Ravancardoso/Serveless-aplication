resource "aws_lambda_function" "s3" {
  function_name = "${var.project_name}-function"
  runtime       = "python3.10"
  handler       = "app.lambda_handler"
  role          = aws_iam_role.lambda_role.arn
  filename      = "lambda.zip"

  layers = [
    aws_lambda_layer_version.this.arn
  ]

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.this.name
      BUCKET     = aws_s3_bucket.this.bucket
      SNS_TOPIC  = aws_sns_topic.this.arn
    }
  }
  tags = merge(
    local.default_tags,
    local.environment_tags,
    { Name = "table-app-todoId" }
  )
}