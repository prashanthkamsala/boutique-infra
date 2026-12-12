terraform {
  backend "gcs" {
    bucket                      = "boutique-517315-tfstate"
    prefix                      = "boutique/dev"
    impersonate_service_account = "terraform-sa@boutique-517315.iam.gserviceaccount.com"
  }
}
