locals {
  name_prefix = "${var.project_name}-${var.environment}"
  common_tags = merge(var.tags, {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  })
}

module "security" {
  source = "../security-iam"

  name_prefix                       = local.name_prefix
  enable_github_oidc                = var.enable_github_oidc
  create_github_oidc_provider       = var.create_github_oidc_provider
  existing_github_oidc_provider_arn = var.existing_github_oidc_provider_arn
  github_repositories               = var.github_repositories
  tags                              = local.common_tags
}

module "networking" {
  source = "../networking"

  name_prefix              = local.name_prefix
  vpc_cidr                 = var.vpc_cidr
  az_count                 = var.az_count
  single_nat_gateway       = var.single_nat_gateway
  kms_key_arn              = module.security.kms_key_arn
  flow_logs_retention_days = var.log_retention_days
  tags                     = local.common_tags
}

module "compute" {
  source = "../compute-ecs"

  name_prefix                = local.name_prefix
  vpc_id                     = module.networking.vpc_id
  public_subnet_ids          = module.networking.public_subnet_ids
  private_subnet_ids         = module.networking.private_subnet_ids
  kms_key_arn                = module.security.kms_key_arn
  execution_role_arn         = module.security.ecs_task_execution_role_arn
  task_role_arn              = module.security.ecs_task_runtime_role_arn
  container_image            = var.container_image
  container_port             = var.container_port
  cpu                        = var.ecs_cpu
  memory                     = var.ecs_memory
  desired_count              = var.ecs_desired_count
  min_capacity               = var.ecs_min_capacity
  max_capacity               = var.ecs_max_capacity
  alb_ingress_cidrs          = var.alb_ingress_cidrs
  acm_certificate_arn        = var.acm_certificate_arn
  log_retention_days         = var.log_retention_days
  enable_deletion_protection = var.enable_deletion_protection
  tags                       = local.common_tags
}

module "storage" {
  source = "../storage-rds"

  name_prefix                = local.name_prefix
  vpc_id                     = module.networking.vpc_id
  database_subnet_ids        = module.networking.database_subnet_ids
  allowed_security_group_ids = [module.compute.ecs_tasks_security_group_id]
  kms_key_arn                = module.security.kms_key_arn
  app_role_name              = module.security.ecs_task_runtime_role_name
  s3_force_destroy           = !var.enable_deletion_protection
  db_instance_class          = var.db_instance_class
  db_multi_az                = var.db_multi_az
  db_backup_retention_days   = var.db_backup_retention_days
  db_deletion_protection     = var.enable_deletion_protection
  db_skip_final_snapshot     = !var.enable_deletion_protection
  tags                       = local.common_tags
}

module "observability" {
  source = "../observability"

  name_prefix      = local.name_prefix
  kms_key_arn      = module.security.kms_key_arn
  alert_email      = var.alert_email
  ecs_cluster_name = module.compute.ecs_cluster_name
  ecs_service_name = module.compute.ecs_service_name
  alb_arn_suffix   = module.compute.alb_arn_suffix
  db_instance_id   = module.storage.db_instance_id
  tags             = local.common_tags
}
