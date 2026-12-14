output "kms_key_arn" {
  description = "ARN of the platform KMS key."
  value       = aws_kms_key.platform.arn
}

output "kms_key_id" {
  description = "ID of the platform KMS key."
  value       = aws_kms_key.platform.key_id
}

output "ecs_task_execution_role_arn" {
  description = "ARN of the ECS task execution IAM role."
  value       = aws_iam_role.ecs_task_execution.arn
}

output "ecs_task_runtime_role_arn" {
  description = "ARN of the ECS task runtime IAM role."
  value       = aws_iam_role.ecs_task_runtime.arn
}

output "ecs_task_runtime_role_name" {
  description = "Name of the ECS task runtime IAM role."
  value       = aws_iam_role.ecs_task_runtime.name
}

output "github_deploy_role_arn" {
  description = "ARN of the GitHub OIDC CI/CD deploy role (null if disabled)."
  value       = var.enable_github_oidc ? aws_iam_role.github_deploy[0].arn : null
}
