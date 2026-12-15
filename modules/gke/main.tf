# Dedicated service account for the GKE nodes.
# Without this, nodes run as the default Compute Engine SA, which has the broad Editor role.
resource "google_service_account" "nodes" {
  project      = var.project_id
  account_id   = "${var.name_prefix}-gke-nodes"
  display_name = "GKE nodes (${var.name_prefix})"
}

locals {
  node_roles = [
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
    "roles/monitoring.viewer",
    "roles/stackdriver.resourceMetadata.writer",
    "roles/artifactregistry.reader",
  ]
}

resource "google_project_iam_member" "nodes" {
  for_each = toset(local.node_roles)

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.nodes.email}"
}

resource "google_container_node_pool" "primary" {
  project    = var.project_id
  name       = "${var.name_prefix}-pool"
  location   = var.zone
  cluster    = google_container_cluster.this.name
  node_count = var.node_count

  management {
    auto_repair  = true
    auto_upgrade = true
  }

  node_config {
    machine_type = var.machine_type
    disk_size_gb = var.disk_size_gb
    disk_type    = "pd-balanced"

    # Run as our least-privilege SA; access is controlled by IAM roles, not scopes.
    service_account = google_service_account.nodes.email
    oauth_scopes    = ["https://www.googleapis.com/auth/cloud-platform"]

    # Pods see the Workload Identity metadata server, not the node's own credentials.
    workload_metadata_config {
      mode = "GKE_METADATA"
    }

    shielded_instance_config {
      enable_secure_boot          = true
      enable_integrity_monitoring = true
    }

    labels = {
      env = var.name_prefix
    }
  }

  # Make sure the roles exist before nodes boot, or they can't ship logs or pull images.
  depends_on = [google_project_iam_member.nodes]
}

# Private control plane -> nodes on 8443, needed by the ingress-nginx admission webhook later.
# GKE adds its own rules for kubelet traffic, but not for this port.
resource "google_compute_firewall" "master_to_webhook" {
  project   = var.project_id
  name      = "${var.name_prefix}-allow-master-webhook"
  network   = var.network_id
  direction = "INGRESS"

  source_ranges           = [var.master_ipv4_cidr_block]
  target_service_accounts = [google_service_account.nodes.email]

  allow {
    protocol = "tcp"
    ports    = ["8443"]
  }
}

resource "google_container_cluster" "this" {
  project  = var.project_id
  name     = "${var.name_prefix}-gke"
  location = var.zone

  network    = var.network_id
  subnetwork = var.subnet_id

  # We manage nodes in a separate node pool resource, so drop the default one.
  remove_default_node_pool = true
  initial_node_count       = 1

  deletion_protection = var.deletion_protection

  # VPC-native: pods and services get real IPs from the subnet's secondary ranges.
  networking_mode = "VPC_NATIVE"
  ip_allocation_policy {
    cluster_secondary_range_name  = var.pods_range_name
    services_secondary_range_name = var.services_range_name
  }

  # Private nodes (no public IPs). The API endpoint stays reachable, but only from allowed CIDRs.
  private_cluster_config {
    enable_private_nodes    = true
    enable_private_endpoint = false
    master_ipv4_cidr_block  = var.master_ipv4_cidr_block
  }

  master_authorized_networks_config {
    dynamic "cidr_blocks" {
      for_each = var.master_authorized_networks
      content {
        cidr_block   = cidr_blocks.value.cidr_block
        display_name = cidr_blocks.value.display_name
      }
    }
  }

  # Lets pods act as GCP service accounts without keys (needed later for CI and add-ons).
  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  release_channel {
    channel = "REGULAR"
  }

  # Managed Gateway API controller (replaces the retired ingress-nginx).
  gateway_api_config {
    channel = "CHANNEL_STANDARD"
  }
}
