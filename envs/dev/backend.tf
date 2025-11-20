terraform {
  backend "s3" {
    bucket         = "terraform-state-ecs-landingzone-dev"
    key            = "apps/${var.project_name}/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
    profile        = "262938238710_AWSAdministratorAccess"
  }
}