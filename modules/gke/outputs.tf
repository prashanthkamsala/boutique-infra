output "cluster_name" {
  description = "GKE cluster name"
  value       = google_container_cluster.this.name
}

output "cluster_location" {
  description = "Zone of the cluster"
  value       = google_container_cluster.this.location
}

output "cluster_endpoint" {
  description = "Public API endpoint (restricted by authorized networks)"
  value       = google_container_cluster.this.endpoint
}

output "node_service_account_email" {
  description = "Service account the nodes run as"
  value       = google_service_account.nodes.email
}

output "workload_pool" {
  description = "Workload Identity pool, used when binding Kubernetes SAs to GCP SAs"
  value       = google_container_cluster.this.workload_identity_config[0].workload_pool
}
