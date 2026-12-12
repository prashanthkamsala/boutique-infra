locals {
  name_prefix = "boutique-${var.environment}"
}

module "network" {
  source      = "../../modules/network"
  name_prefix = local.name_prefix
  region      = var.region
}

module "gke" {
  source = "../../modules/gke"

  project_id  = var.project_id
  name_prefix = local.name_prefix
  zone        = var.zone

  network_id          = module.network.network_id
  subnet_id           = module.network.subnet_id
  pods_range_name     = module.network.pods_range_name
  services_range_name = module.network.services_range_name

  master_authorized_networks = [
    {
      cidr_block   = var.my_ip_cidr
      display_name = "my-laptop"
    }
  ]
}

module "artifact_registry" {
  source = "../../modules/artifact-registry"

  project_id = var.project_id
  location   = var.region

  writer_members = [
    "serviceAccount:github-ci-sa@${var.project_id}.iam.gserviceaccount.com",
  ]
}
