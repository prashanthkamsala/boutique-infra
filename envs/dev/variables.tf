variable "project_id" {
  type        = string
  description = "GCP project ID"
}

variable "region" {
  type        = string
  description = "Default region"
  default     = "asia-south1"
}

variable "environment" {
  type        = string
  description = "Environment name, used in resource names"
  default     = "dev"
}
