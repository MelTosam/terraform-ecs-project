locals {
  environment = terraform.workspace != "default" ? terraform.workspace : "dev"

  default_tags = merge(
    {
      Project     = var.app_name
      Environment = local.environment
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}
