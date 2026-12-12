output "sonarqube_url" {
  description = "Web UI and the SONAR_HOST_URL for CI"
  value       = "http://${google_compute_address.sonarqube.address}:9000"
}

output "public_ip" {
  description = "Static public IP of the VM"
  value       = google_compute_address.sonarqube.address
}

output "instance_name" {
  description = "VM name, for gcloud ssh and logs"
  value       = google_compute_instance.sonarqube.name
}
