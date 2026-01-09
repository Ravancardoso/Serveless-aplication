resource "aws_cognito_user_pool" "this" {
  name = "${var.project_name}-user-pool"

  tags = merge(
    local.default_tags,
    local.environment_tags,
    { Name = "app-todo-serveless" }
  )
}

resource "aws_cognito_user_pool_client" "this" {
  name                                 = "${var.project_name}-client"
  user_pool_id                         = aws_cognito_user_pool.this.id
  generate_secret                      = false
  allowed_oauth_flows                  = ["implicit"]
  allowed_oauth_flows_user_pool_client = true
  allowed_oauth_scopes                 = ["openid"]
  callback_urls                        = ["https://example.com/logout"]
  supported_identity_providers         = ["COGNITO"]
}

resource "aws_cognito_user_pool_domain" "this" {
  domain       = var.service_domain
  user_pool_id = aws_cognito_user_pool.this.id

}
