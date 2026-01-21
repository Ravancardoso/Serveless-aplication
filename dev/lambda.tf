resource "aws_lambda_function" "s3" {
  function_name = "${var.project_name}-function-s3"
  runtime       = "python3.10"
  handler       = "app.lambda_handler"
  role          = aws_iam_role.lambda_role.arn
  filename      = "lambda.zip"

   layers = [
    aws_lambda_layer_version.python.arn
  ]

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.this.name
      BUCKET     = aws_s3_bucket.notifications.bucket
      SNS_TOPIC  = aws_sns_topic.this.arn
    }
  }
  tags = merge(
    local.default_tags,
    local.environment_tags,
    { Name = "lambda-function-s3" }
  )
}


# Lambda Layer

resource "aws_lambda_function" "api" {
  function_name = "${var.project_name}-api"
  runtime       = "python3.11"
  handler       = "app.lambda_handler"
  role          = aws_iam_role.lambda_exec.arn

  filename         = "${path.module}/../lambda-api/lambda.zip"
  source_code_hash = filebase64sha256("${path.module}/../lambda-api/lambda.zip")

  layers = [
    aws_lambda_layer_version.python.arn
  ]

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.this.name
    }
  }

  tags = merge(
    local.default_tags,
    local.environment_tags,
    { Name = "Lambda-layer-api" }
  )
}



# Lambda DynamoDB


resource "aws_lambda_function" "dynamo" {
  function_name = "${var.project_name}-dynamo"
  runtime       = "python3.11"
  handler       = "app.lambda_handler"
  role          = aws_iam_role.lambda_dynamo_role.arn

  filename         = "${path.module}/../lambda-dynamo/lambda-dynamo.zip"
  source_code_hash = filebase64sha256("${path.module}/../lambda-dynamo/lambda-dynamo.zip")

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.this.name
    }
  }

  tags = merge(
    local.default_tags,
    local.environment_tags,
    { Name = "Lambda-DynamdoDB-api" }
  )
}