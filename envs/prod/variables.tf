variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, prod, etc.)"
  type        = string
  default     = "dev"
}

variable "ecr_repository_name" {
  description = "ECR repository name"
  type        = string
  # default     = "-${var.environment}"
}

variable "image_tag" {
  description = "The image tag in ecr repository for the lambda function"
  type        = string
  # default     = ""
}

variable "platform_state_bucket" {
  description = "S3 bucket for platform Terraform state"
  type        = string
}

variable "platform_state_key" {
  description = "S3 key for platform Terraform state"
  type        = string
}

variable "platform_state_region" {
  description = "AWS region for platform state bucket"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile to use for authentication"
  type        = string
}

variable "aws_account_id" {
  description = "AWS account ID"
  type        = number
}