variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "github_repository" {
  description = "Only workflows from this repository may authenticate, as owner/name"
  type        = string
}

variable "ci_service_account_email" {
  description = "Service account that GitHub Actions will impersonate"
  type        = string
}

variable "pool_id" {
  description = "Workload Identity pool ID"
  type        = string
  default     = "github-pool"
}
