variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for all resource names, e.g. boutique-dev"
  type        = string
}

variable "region" {
  description = "Region for the static IP"
  type        = string
}

variable "zone" {
  description = "Zone for the VM"
  type        = string
}

variable "network_id" {
  description = "VPC network ID from the network module"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID from the network module"
  type        = string
}

variable "allowed_cidrs" {
  description = "CIDRs allowed to reach SonarQube on port 9000. Required, with no default, so the caller must decide."
  type        = list(string)
}

variable "machine_type" {
  description = "SonarQube needs about 4 GB of RAM or more"
  type        = string
  default     = "e2-standard-2"
}

variable "disk_size_gb" {
  description = "Boot disk size"
  type        = number
  default     = 50
}
