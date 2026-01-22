resource "aws_lambda_function" "s3" {
  function_name = "${var.project_name}-function-s3"
  runtime       = "python3.10"
  handler       = "app.lambda_handler"
  role          = aws_iam_role.lambda_exec.arn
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

  filename         = "${path.module}/../lambda-api/lambda-api.zip"
  source_code_hash = filebase64sha256("${path.module}/../lambda-api/lambda-api.zip")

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
  role          = aws_iam_role.lambda_exec.arn

  filename         = "${path.module}/../lambda-dynamo/lambda-dynamo.zip"
  source_code_hash = filebase64sha256("${path.module}/../Layers/lambda-dynamo/lambda-dynamo.zip")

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



# Lambda S3 process



resource "aws_lambda_function" "s3_processor" {
  function_name = "${var.project_name}-s3-processor"
  role          = aws_iam_role.lambda_exec.arn
  runtime       = "python3.11"
  handler       = "app.lambda_handler"

  filename = "${path.module}/../s3/s3.zip"

  source_code_hash = filebase64sha256(
    "${path.module}/../s3/s3.zip"
  )

  layers = [
    aws_lambda_layer_version.python.arn
  ]
}




# permisson S3

resource "aws_lambda_permission" "allow_s3" {
  statement_id  = "AllowS3Invoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.s3_processor.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.notifications.arn
}
