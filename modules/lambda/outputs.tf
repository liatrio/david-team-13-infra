output "api_gateway_url" {
  description = "The root URL of the API Gateway"
  value       = aws_api_gateway_stage.rest_api_stage.invoke_url
}

