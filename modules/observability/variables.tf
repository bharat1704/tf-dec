variable "name_prefix" {
  description = "Prefix applied to observability resources."
  type        = string
}

variable "kms_key_arn" {
  description = "KMS key ARN used to encrypt the SNS alert topic."
  type        = string
}

variable "alert_email" {
  description = "Optional email address subscribed to CloudWatch alarm notifications."
  type        = string
  default     = null
}

variable "ecs_cluster_name" {
  description = "ECS cluster name to monitor."
  type        = string
}

variable "ecs_service_name" {
  description = "ECS service name to monitor."
  type        = string
}

variable "alb_arn_suffix" {
  description = "ALB ARN suffix to monitor."
  type        = string
}

variable "db_instance_id" {
  description = "RDS instance identifier to monitor."
  type        = string
}

variable "tags" {
  description = "Additional tags applied to observability resources."
  type        = map(string)
  default     = {}
}
