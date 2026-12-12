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

variable "zone" {
  description = "Zone for the zonal GKE cluster"
  type        = string
  default     = "asia-south1-a"
}

variable "my_ip_cidr" {
  description = "Your public IPv4 as a /32, allowed to reach the Kubernetes API"
  type        = string
}
