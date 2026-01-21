resource "aws_sns_topic" "this" {
  name = "${var.project_name}-topic"

  tags = merge(
    local.default_tags,
    local.environment_tags,
    { Name = "topic" }
  )
}


resource "aws_sns_topic_subscription" "lambda" {
  topic_arn = aws_sns_topic.this.arn
  protocol  = "lambda"
  endpoint  = aws_lambda_function.s3.arn
}


resource "aws_lambda_permission" "allow_sns" {
  statement_id  = "AllowSNSToInvokeLambda"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.s3.function_name
  principal     = "sns.amazonaws.com"
  source_arn    = aws_sns_topic.this.arn
}
