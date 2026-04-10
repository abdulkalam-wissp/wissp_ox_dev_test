locals {
  gcp_service_list = [
    "cloudbuild.googleapis.com",
    "serviceusage.googleapis.com",
    "compute.googleapis.com",
    "secretmanager.googleapis.com",
    "clouddeploy.googleapis.com",
    "composer.googleapis.com",
  ]
}

resource "google_project_service" "gcp_services" {
  for_each           = toset(local.gcp_service_list)
  project            = var.project_id
  service            = each.key
  disable_on_destroy = false

  lifecycle {
    prevent_destroy = true
  }
}
