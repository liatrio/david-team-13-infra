terraform {
  required_version = ">= 1.10.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.10.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  function_name      = "${var.project_name}-lambda-example"
  private_subnet_ids = data.terraform_remote_state.platform.outputs.private_subnet_ids
  vpc_id             = data.terraform_remote_state.platform.outputs.vpc_id
}

resource "aws_lambda_function" "lambda" {
  function_name = "${local.function_name}-${var.environment}"
  role          = aws_iam_role.lambda_exec_role.arn
  package_type  = "Image"
  image_uri     = "${data.aws_ecr_repository.lambda.repository_url}:${var.image_tag}"
  region        = var.aws_region

  memory_size = 512
  timeout     = 180

  architectures = ["arm64"]

  tags = {
    Name        = "${local.function_name}-lambda"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

