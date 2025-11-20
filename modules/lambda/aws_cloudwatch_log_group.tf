# CloudWatch Log Group for ECS logs
resource "aws_cloudwatch_log_group" "lambda" {
  name              = "/ecs/${local.function_name}/${var.environment}"
  retention_in_days = 14

  tags = {
    Name        = "${local.function_name}-lambda-logs"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
