variable "name_prefix" {
  type        = string
  description = "Prefix for every resource name, for example boutique-dev"
}

variable "region" {
  type        = string
  description = "Region for the subnet, router and NAT"
}

variable "subnet_cidr" {
  type        = string
  description = "Primary range for node IPs"
  default     = "10.10.0.0/20"
}

variable "pods_cidr" {
  type        = string
  description = "Secondary range for pod IPs"
  default     = "10.20.0.0/16"
}

variable "services_cidr" {
  type        = string
  description = "Secondary range for Kubernetes Service IPs"
  default     = "10.30.0.0/20"
}
