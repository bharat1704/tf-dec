variable "name_prefix" {
  description = "Prefix applied to security and IAM resource names."
  type        = string
}

variable "kms_deletion_window_days" {
  description = "Waiting period before KMS key deletion (7-30 days)."
  type        = number
  default     = 30
}

variable "enable_github_oidc" {
  description = "Whether to create a GitHub Actions OIDC deploy role."
  type        = bool
  default     = false
}

variable "create_github_oidc_provider" {
  description = "Whether to create the account-level GitHub OIDC provider (set false if one already exists)."
  type        = bool
  default     = true
}

variable "existing_github_oidc_provider_arn" {
  description = "ARN of an existing GitHub OIDC provider when create_github_oidc_provider is false."
  type        = string
  default     = null
}

variable "github_repositories" {
  description = "List of GitHub repositories (owner/repo) allowed to assume the CI/CD deploy role."
  type        = list(string)
  default     = []
}

variable "github_deploy_policy_arns" {
  description = "IAM policy ARNs attached to the GitHub OIDC deploy role."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Additional tags applied to security and IAM resources."
  type        = map(string)
  default     = {}
}
