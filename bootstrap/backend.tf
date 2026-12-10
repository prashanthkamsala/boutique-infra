terraform {
  backend "gcs" {
    bucket                      = "boutique-517315-tfstate"
    prefix                      = "bootstrap"
    impersonate_service_account = "terraform-sa@boutique-517315.iam.gserviceaccount.com"
  }
}
