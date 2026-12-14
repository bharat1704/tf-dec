output "vpc_id" {
  value = module.platform.vpc_id
}

output "alb_dns_name" {
  value = module.platform.alb_dns_name
}

output "ecs_cluster_name" {
  value = module.platform.ecs_cluster_name
}

output "ecs_service_name" {
  value = module.platform.ecs_service_name
}

output "app_bucket_name" {
  value = module.platform.app_bucket_name
}

output "db_endpoint" {
  value = module.platform.db_endpoint
}

output "db_master_user_secret_arn" {
  value = module.platform.db_master_user_secret_arn
}

output "alerts_topic_arn" {
  value = module.platform.alerts_topic_arn
}

output "dashboard_name" {
  value = module.platform.dashboard_name
}

output "github_deploy_role_arn" {
  value = module.platform.github_deploy_role_arn
}
