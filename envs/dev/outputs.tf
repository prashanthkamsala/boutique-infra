output "cluster_name" {
  value = module.gke.cluster_name
}

output "get_credentials_command" {
  description = "Run this to point kubectl at the cluster"
  value       = "gcloud container clusters get-credentials ${module.gke.cluster_name} --zone ${module.gke.cluster_location} --project ${var.project_id}"
}

output "artifact_registry_url" {
  description = "Prefix for image names pushed by CI"
  value       = module.artifact_registry.repository_url
}

output "sonarqube_url" {
  description = "SonarQube UI and the SONAR_HOST_URL for CI"
  value       = module.sonarqube.sonarqube_url
}

output "workload_identity_provider" {
  description = "Value for the google-github-actions/auth step in CI"
  value       = module.github_wif.workload_identity_provider
}
