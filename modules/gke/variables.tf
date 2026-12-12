variable "project_id" {
  description = "GCP project ID (used for the Workload Identity pool and IAM roles)"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for all resource names, e.g. boutique-dev"
  type        = string
}

variable "zone" {
  description = "Zone for the zonal cluster, e.g. asia-south1-a"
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

variable "pods_range_name" {
  description = "Name of the subnet secondary range used for pods"
  type        = string
}

variable "services_range_name" {
  description = "Name of the subnet secondary range used for services"
  type        = string
}

variable "master_ipv4_cidr_block" {
  description = "Private /28 range for the control plane. Must not overlap any other range."
  type        = string
  default     = "172.16.0.0/28"
}

variable "master_authorized_networks" {
  description = "CIDRs allowed to reach the Kubernetes API, e.g. your own public IP"
  type = list(object({
    cidr_block   = string
    display_name = string
  }))
  default = []
}

variable "node_count" {
  description = "Number of nodes in the node pool"
  type        = number
  default     = 2
}

variable "machine_type" {
  description = "Machine type for nodes"
  type        = string
  default     = "e2-standard-2"
}

variable "disk_size_gb" {
  description = "Boot disk size per node"
  type        = number
  default     = 50
}

variable "deletion_protection" {
  description = "Protect the cluster from accidental deletion. False for this lab so teardown works."
  type        = bool
  default     = false
}
