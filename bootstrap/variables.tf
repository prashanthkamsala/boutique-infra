variable "project_id" {
  type        = string
  description = "GCP project that owns the state bucket"
}

variable "region" {
  type        = string
  description = "Location of the state bucket"
  default     = "asia-south1"
}
