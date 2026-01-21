resource "aws_lambda_layer_version" "python" {
  layer_name          = "${var.project_name}-python-layer"
  description         = "Python dependencies for Lambdas"
  compatible_runtimes = ["python3.10"]

  filename         = "${path.module}/../Layers/Python/layer.zip"
  source_code_hash = filebase64sha256("${path.module}/../Layers/Python/layer.zip")
}