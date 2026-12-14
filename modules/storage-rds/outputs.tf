output "app_bucket_name" {
  description = "Name of the encrypted application S3 bucket."
  value       = aws_s3_bucket.app_data.id
}

output "app_bucket_arn" {
  description = "ARN of the encrypted application S3 bucket."
  value       = aws_s3_bucket.app_data.arn
}

output "db_instance_id" {
  description = "Identifier of the RDS PostgreSQL instance (used by observability alarms)."
  value       = aws_db_instance.this.id
}

output "db_endpoint" {
  description = "Connection endpoint for the RDS PostgreSQL instance."
  value       = aws_db_instance.this.endpoint
}

output "db_master_user_secret_arn" {
  description = "ARN of the Secrets Manager secret holding RDS master credentials."
  value       = aws_db_instance.this.master_user_secret[0].secret_arn
}

output "rds_security_group_id" {
  description = "Security group ID attached to the RDS instance."
  value       = aws_security_group.rds.id
}
