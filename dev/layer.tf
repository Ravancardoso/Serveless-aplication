resource "aws_lambda_layer_version" "python" {
  layer_name  = "${var.project_name}-python-layer"
  description = "Python dependencies for Lambdas"

  compatible_runtimes = ["python3.11"]

  filename = "${path.module}/../Layers/layer-python.zip"

  source_code_hash = filebase64sha256(
    "${path.module}/../Layers/layer-python.zip"
  )
}