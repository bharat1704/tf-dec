variable "name_prefix" {
  description = "Prefix applied to compute and load balancer resources."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the ALB and ECS service are deployed."
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the Application Load Balancer."
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for ECS Fargate tasks."
  type        = list(string)
}

variable "kms_key_arn" {
  description = "KMS key ARN for ECS log encryption."
  type        = string
}

variable "execution_role_arn" {
  description = "IAM role ARN for ECS task execution (image pulls, logs, secrets)."
  type        = string
}

variable "task_role_arn" {
  description = "IAM role ARN assumed by the running application container."
  type        = string
}

variable "container_image" {
  description = "Container image URI to run in the ECS service."
  type        = string
  default     = "public.ecr.aws/nginx/nginx:stable"
}

variable "container_port" {
  description = "Container port exposed by the application."
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "HTTP path probed by the ALB target group health check."
  type        = string
  default     = "/"
}

variable "cpu" {
  description = "Fargate task CPU units (e.g. 256, 512, 1024)."
  type        = number
  default     = 256
}

variable "memory" {
  description = "Fargate task memory in MiB (e.g. 512, 1024, 2048)."
  type        = number
  default     = 512
}

variable "desired_count" {
  description = "Initial desired number of ECS tasks."
  type        = number
  default     = 2
}

variable "min_capacity" {
  description = "Minimum ECS task count for autoscaling."
  type        = number
  default     = 1
}

variable "max_capacity" {
  description = "Maximum ECS task count for autoscaling."
  type        = number
  default     = 4
}

variable "autoscaling_cpu_target" {
  description = "Target average CPU utilization percentage for ECS autoscaling."
  type        = number
  default     = 70
}

variable "autoscaling_memory_target" {
  description = "Target average memory utilization percentage for ECS autoscaling."
  type        = number
  default     = 75
}

variable "alb_ingress_cidrs" {
  description = "CIDR blocks permitted to reach the Application Load Balancer."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "acm_certificate_arn" {
  description = "Optional ACM certificate ARN. When provided, enables HTTPS (443) and redirects HTTP (80) to HTTPS."
  type        = string
  default     = null
}

variable "environment_variables" {
  description = "Non-sensitive environment variables injected into the container."
  type        = map(string)
  default     = {}
}

variable "log_retention_days" {
  description = "CloudWatch log retention in days for application container logs."
  type        = number
  default     = 30
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection on the ALB."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Additional tags applied to compute resources."
  type        = map(string)
  default     = {}
}
