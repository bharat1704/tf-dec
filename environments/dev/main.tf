module "platform" {
  source = "../../modules/platform-stack"

  project_name = var.project_name
  environment  = "dev"
  vpc_cidr     = var.vpc_cidr

  # Dev cost-optimized defaults
  az_count                   = 2
  single_nat_gateway         = true
  ecs_cpu                    = 256
  ecs_memory                 = 512
  ecs_desired_count          = 1
  ecs_min_capacity           = 1
  ecs_max_capacity           = 3
  db_instance_class          = "db.t4g.micro"
  db_multi_az                = false
  db_backup_retention_days   = 7
  enable_deletion_protection = false
  log_retention_days         = 14

  container_image     = var.container_image
  acm_certificate_arn = var.acm_certificate_arn
  alert_email         = var.alert_email
  enable_github_oidc  = var.enable_github_oidc
  github_repositories = var.github_repositories
}
