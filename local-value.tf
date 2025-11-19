locals {
  project     = var.project
  environment = var.environment
  common_tags = {
    project     = local.project
    environment = local.environment
  }
}
