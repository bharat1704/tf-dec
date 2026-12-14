output "state_bucket_name" {
  description = "Name of the S3 bucket storing Terraform remote state."
  value       = aws_s3_bucket.tfstate.id
}

output "lock_table_name" {
  description = "Name of the DynamoDB table used for Terraform state locking."
  value       = aws_dynamodb_table.tflock.name
}

output "kms_key_arn" {
  description = "ARN of the KMS key encrypting Terraform state and lock records."
  value       = aws_kms_key.tfstate.arn
}
