output "vpc_id" {
  description = "VPC ID."
  value       = module.networking.vpc_id
}

output "alb_dns_name" {
  description = "Application Load Balancer DNS name."
  value       = module.compute.alb_dns_name
}

output "ecs_cluster_name" {
  description = "ECS cluster name."
  value       = module.compute.ecs_cluster_name
}

output "ecs_service_name" {
  description = "ECS service name."
  value       = module.compute.ecs_service_name
}

output "app_bucket_name" {
  description = "Encrypted S3 application bucket name."
  value       = module.storage.app_bucket_name
}

output "db_endpoint" {
  description = "RDS PostgreSQL endpoint."
  value       = module.storage.db_endpoint
}

output "db_master_user_secret_arn" {
  description = "Secrets Manager ARN storing RDS master credentials."
  value       = module.storage.db_master_user_secret_arn
}

output "alerts_topic_arn" {
  description = "SNS topic ARN for CloudWatch alarms."
  value       = module.observability.alerts_topic_arn
}

output "dashboard_name" {
  description = "CloudWatch dashboard name."
  value       = module.observability.dashboard_name
}

output "github_deploy_role_arn" {
  description = "GitHub Actions OIDC deploy role ARN (null if disabled)."
  value       = module.security.github_deploy_role_arn
}
