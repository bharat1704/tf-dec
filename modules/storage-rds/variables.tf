variable "name_prefix" {
  description = "Prefix applied to storage and database resources."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the RDS security group will be created."
  type        = string
}

variable "database_subnet_ids" {
  description = "List of isolated subnet IDs for the RDS subnet group."
  type        = list(string)
}

variable "allowed_security_group_ids" {
  description = "Security group IDs permitted to connect to PostgreSQL on port 5432."
  type        = list(string)
  default     = []
}

variable "kms_key_arn" {
  description = "KMS key ARN used to encrypt S3 objects, RDS storage, and the RDS master secret."
  type        = string
}

variable "app_role_name" {
  description = "Optional IAM role name granted read/write access to the application S3 bucket."
  type        = string
  default     = null
}

variable "s3_force_destroy" {
  description = "Allow Terraform to destroy non-empty S3 buckets (recommended false in prod)."
  type        = bool
  default     = false
}

variable "db_name" {
  description = "Initial PostgreSQL database name."
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Master username for RDS PostgreSQL."
  type        = string
  default     = "postgres"
}

variable "db_engine_version" {
  description = "PostgreSQL engine version."
  type        = string
  default     = "16.4"
}

variable "db_parameter_family" {
  description = "RDS parameter group family matching db_engine_version."
  type        = string
  default     = "postgres16"
}

variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t4g.micro"
}

variable "db_allocated_storage" {
  description = "Initial allocated storage in GiB."
  type        = number
  default     = 20
}

variable "db_max_allocated_storage" {
  description = "Maximum storage autoscaling limit in GiB."
  type        = number
  default     = 100
}

variable "db_multi_az" {
  description = "Whether to deploy RDS across multiple Availability Zones."
  type        = bool
  default     = false
}

variable "db_backup_retention_days" {
  description = "Number of days to retain automated RDS backups."
  type        = number
  default     = 7
}

variable "db_deletion_protection" {
  description = "Enable deletion protection on the RDS instance."
  type        = bool
  default     = false
}

variable "db_skip_final_snapshot" {
  description = "Skip final snapshot on RDS destruction (recommended false in prod)."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Additional tags applied to storage and RDS resources."
  type        = map(string)
  default     = {}
}
