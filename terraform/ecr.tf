resource "aws_ecr_repository" "app_repo" {
  name = "sample-app-repo"

  force_delete = true   # <--- add this line

  tags = local.default_tags
}
