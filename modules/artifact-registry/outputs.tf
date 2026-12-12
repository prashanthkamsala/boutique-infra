output "repository_id" {
  description = "Repository name"
  value       = google_artifact_registry_repository.this.repository_id
}

output "repository_url" {
  description = "Prefix for image names: <this>/<image>:<tag>"
  value       = "${var.location}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.this.repository_id}"
}
