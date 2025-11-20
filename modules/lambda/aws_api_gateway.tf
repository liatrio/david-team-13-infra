resource "aws_api_gateway_rest_api" "rest-api" {
  name        = var.api_name
  description = "REST API Gateway"
  body = templatefile("${path.module}/../../openapi.yaml.tpl", {
    region     = var.aws_region
    lambda_arn = aws_lambda_function.lambda.arn
  })

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = {
    Name        = "${local.function_name}-apigateway-rest"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_api_gateway_deployment" "rest-api-deployment" {
  rest_api_id = aws_api_gateway_rest_api.rest-api.id

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_rest_api.rest-api.body,
      aws_lambda_function.lambda.arn,
    ]))
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "rest-api-stage" {
  deployment_id = aws_api_gateway_deployment.rest-api-deployment.id
  rest_api_id   = aws_api_gateway_rest_api.rest-api.id
  stage_name    = var.environment
}

resource "aws_lambda_permission" "allow-api-gateway" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.rest-api.execution_arn}/*/*"
}
