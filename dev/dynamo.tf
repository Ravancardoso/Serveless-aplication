resource "aws_dynamodb_table" "this" {
  name         = "${var.project_name}-todo"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "TodoId"

  attribute {
    name = "TodoId"
    type = "S"
  }

  tags = merge(
    local.default_tags,
    local.environment_tags,
    { Name = "table-app-todoId" }
  )
}

resource "aws_dynamodb_table_item" "todo" {
  table_name = aws_dynamodb_table.this.name
  hash_key   = aws_dynamodb_table.this.hash_key

  item = <<ITEM
{
  "id": {"S": "1"},
  "task": {"S": "Estudar AWS Cognito e Serverless"},
  "done": {"S": "0"}
}
ITEM
}