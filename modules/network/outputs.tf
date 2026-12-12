output "network_id" {
  description = "ID of the VPC, used by the GKE module"
  value       = google_compute_network.vpc.id
}

output "network_name" {
  description = "Name of the VPC, used by firewall rules"
  value       = google_compute_network.vpc.name
}

output "subnet_id" {
  description = "ID of the node subnet"
  value       = google_compute_subnetwork.nodes.id
}

output "pods_range_name" {
  description = "Name of the secondary range for pods"
  value       = "pods"
}

output "services_range_name" {
  description = "Name of the secondary range for Services"
  value       = "services"
}
