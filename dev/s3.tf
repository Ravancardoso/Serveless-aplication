resource "aws_s3_bucket" "notifications" {
  bucket        = "${var.project_name}-notifications-${var.environment}"
  force_destroy = true
  tags = merge(
    local.default_tags,
    local.environment_tags,
    { Name = "Bucket-s3-lambda" }
  )
}


# notification lambda function


resource "aws_s3_bucket_notification" "this" {
  bucket = aws_s3_bucket.notifications.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.s3.arn
    events              = ["s3:ObjectCreated:*"]
  }

  depends_on = [
    aws_lambda_permission.allow_s3
  ]
}