module "platform" {
  source = "../../modules/platform-stack"

  project_name = var.project_name
  environment  = "prod"
  vpc_cidr     = var.vpc_cidr

  # Production HA & security-hardened defaults
  az_count                   = 3
  single_nat_gateway         = false
  ecs_cpu                    = 512
  ecs_memory                 = 1024
  ecs_desired_count          = 3
  ecs_min_capacity           = 3
  ecs_max_capacity           = 12
  db_instance_class          = "db.t4g.medium"
  db_multi_az                = true
  db_backup_retention_days   = 30
  enable_deletion_protection = true
  log_retention_days         = 90

  container_image                   = var.container_image
  acm_certificate_arn               = var.acm_certificate_arn
  alert_email                       = var.alert_email
  enable_github_oidc                = var.enable_github_oidc
  create_github_oidc_provider       = var.create_github_oidc_provider
  existing_github_oidc_provider_arn = var.existing_github_oidc_provider_arn
  github_repositories               = var.github_repositories
}
