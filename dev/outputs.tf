
# API GATEWAY


output "api_gateway_invoke_url" {
  description = "Invoke URL of the API Gateway stage"
  value       = aws_api_gateway_stage.dev.invoke_url
}

output "api_gateway_id" {
  description = "ID of the API Gateway REST API"
  value       = aws_api_gateway_rest_api.this.id
}


# COGNITO


output "cognito_user_pool_id" {
  description = "Cognito User Pool ID"
  value       = aws_cognito_user_pool.this.id
}

output "cognito_user_pool_client_id" {
  description = "Cognito User Pool Client ID"
  value       = aws_cognito_user_pool_client.this.id
}

output "cognito_domain" {
  description = "Cognito hosted UI domain"
  value       = aws_cognito_user_pool_domain.this.domain
}


# LAMBDA


output "lambda_dynamo_function_name" {
  description = "Lambda function name responsible for DynamoDB operations"
  value       = aws_lambda_function.dynamo.function_name
}

output "lambda_s3_function_name" {
  description = "Lambda function name triggered by S3 events"
  value       = aws_lambda_function.s3.function_name
}


# LAMBDA LAYER


output "lambda_python_layer_arn" {
  description = "ARN of the Python Lambda Layer"
  value       = aws_lambda_layer_version.python.arn
}


# DYNAMODB

output "dynamodb_table_name" {
  description = "DynamoDB table name"
  value       = aws_dynamodb_table.this.name
}


# S3


output "s3_notifications_bucket_name" {
  description = "S3 bucket name used for notifications"
  value       = aws_s3_bucket.notifications.bucket
}


# SNS

output "sns_topic_arn" {
  description = "SNS Topic ARN"
  value       = aws_sns_topic.this.arn
}
