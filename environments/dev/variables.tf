variable "aws_region" {
  description = "AWS region for the dev environment."
  type        = string
  default     = "us-east-1"
}

variable "assume_role_arn" {
  description = "Optional IAM role ARN to assume for cross-account deployments (leave null for direct OIDC auth)."
  type        = string
  default     = null
}

variable "project_name" {
  description = "Short project identifier."
  type        = string
  default     = "infra-platform"
}

variable "vpc_cidr" {
  description = "VPC CIDR block for dev."
  type        = string
  default     = "10.10.0.0/16"
}

variable "container_image" {
  description = "Container image URI deployed to ECS."
  type        = string
  default     = "public.ecr.aws/nginx/nginx:stable"
}

variable "alert_email" {
  description = "Optional email address for alarm notifications."
  type        = string
  default     = null
}

variable "acm_certificate_arn" {
  description = "Optional ACM certificate ARN for HTTPS."
  type        = string
  default     = null
}

variable "enable_github_oidc" {
  description = "Provision a GitHub OIDC CI/CD role."
  type        = bool
  default     = false
}

variable "github_repositories" {
  description = "GitHub repositories (owner/repo) allowed to assume the CI/CD role."
  type        = list(string)
  default     = []
}
