# Get ECR repository
data "aws_ecr_repository" "lambda" {
  name   = var.ecr_repository_name
  region = var.aws_region
}

data "aws_caller_identity" "current" {}
