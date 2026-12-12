variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "location" {
  description = "Region for the repository, e.g. asia-south1"
  type        = string
}

variable "repository_id" {
  description = "Repository name"
  type        = string
  default     = "boutique"
}

variable "writer_members" {
  description = "IAM members allowed to push images, e.g. serviceAccount:github-ci-sa@PROJECT.iam.gserviceaccount.com"
  type        = list(string)
  default     = []
}
