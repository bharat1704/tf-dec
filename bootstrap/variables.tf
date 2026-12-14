variable "aws_region" {
  description = "AWS region where the remote state resources will be created."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short project identifier used as a resource prefix."
  type        = string
  default     = "infra-platform"
}

variable "state_bucket_name" {
  description = "Globally unique S3 bucket name for Terraform remote state. Leave null to auto-generate with account ID."
  type        = string
  default     = null
}

variable "lock_table_name" {
  description = "DynamoDB table name for Terraform state locking."
  type        = string
  default     = null
}

variable "noncurrent_version_retention_days" {
  description = "Number of days to retain noncurrent Terraform state object versions."
  type        = number
  default     = 90
}
