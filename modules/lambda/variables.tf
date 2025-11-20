variable "aws_region" {
  description = "The AWS region to deploy the API Gateway to"
  type        = string
  default     = "us-east-1"
}

variable "api_name" {
  description = "The name of the API Gateway"
  type        = string
  default     = "test-api"
}

variable "lambda_function_name" {
  description = "The name of the lambda function"
  type        = string
  default     = "test-lambda"
}

variable "ecr_repository_name" {
  description = "The name of the ECR repository"
  type        = string
}

variable "image_tag" {
  description = "The image tag in ecr repository for the lambda function"
  type        = string
}

variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "environment" {
  description = "The environment name (dev, prod, etc.)"
  type        = string
}

variable "platform_state_bucket" {
  description = "S3 bucket name for platform state"
  type        = string
}

variable "platform_state_key" {
  description = "S3 bucket key for platform state"
  type        = string
}

variable "platform_state_region" {
  description = "AWS region for platform state bucket"
  type        = string
  default     = "us-east-1"
}
