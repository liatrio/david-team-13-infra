# Example module usage - replace with your actual modules
module "lambda" {
  source = "../../modules/lambda"

  project_name          = var.project_name
  environment           = var.environment
  aws_region            = var.aws_region
  ecr_repository_name   = var.ecr_repository_name
  image_tag             = var.image_tag
  platform_state_bucket = var.platform_state_bucket
  platform_state_key    = var.platform_state_key
  platform_state_region = var.platform_state_region
  aws_account_id        = var.aws_account_id
}
