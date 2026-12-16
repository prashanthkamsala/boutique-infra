output "workload_identity_provider" {
  description = "Full provider name, used by the google-github-actions/auth step"
  value       = google_iam_workload_identity_pool_provider.github.name
}

output "ci_service_account_email" {
  description = "Service account the workflow impersonates"
  value       = var.ci_service_account_email
}
