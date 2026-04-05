
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  location  = var.location
}

module "gcs_bucket" {
  source       = "../../modules/gcs_bucket"
  project_id   = var.project_id
  location       = var.location
  bucket_name  = var.bucket_name
}
