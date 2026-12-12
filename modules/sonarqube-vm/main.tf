# Dedicated service account with no roles: the VM has no reason to call any GCP API.
resource "google_service_account" "sonarqube" {
  project      = var.project_id
  account_id   = "${var.name_prefix}-sonarqube"
  display_name = "SonarQube VM (${var.name_prefix})"
}

# Reserved address so the URL doesn't change when the VM restarts.
resource "google_compute_address" "sonarqube" {
  project      = var.project_id
  name         = "${var.name_prefix}-sonarqube-ip"
  region       = var.region
  address_type = "EXTERNAL"
}

resource "google_compute_instance" "sonarqube" {
  project      = var.project_id
  name         = "${var.name_prefix}-sonarqube"
  zone         = var.zone
  machine_type = var.machine_type

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = var.disk_size_gb
      type  = "pd-balanced"
    }
  }

  network_interface {
    subnetwork = var.subnet_id
    access_config {
      nat_ip = google_compute_address.sonarqube.address
    }
  }

  service_account {
    email  = google_service_account.sonarqube.email
    scopes = ["cloud-platform"]
  }

  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }

  metadata_startup_script   = file("${path.module}/startup.sh")
  allow_stopping_for_update = true
}

resource "google_compute_firewall" "sonarqube" {
  project   = var.project_id
  name      = "${var.name_prefix}-allow-sonarqube"
  network   = var.network_id
  direction = "INGRESS"

  source_ranges           = var.allowed_cidrs
  target_service_accounts = [google_service_account.sonarqube.email]

  allow {
    protocol = "tcp"
    ports    = ["9000"]
  }
}
