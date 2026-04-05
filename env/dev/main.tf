terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.0.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region   # provider accepts region, NOT location
}

#GCS Module

module "gcs_bucket" {
  source = "../../modules/gcs_bucket"

  project_id    = var.project_id
  bucket_name   = var.bucket_name
  location      = var.location      # module needs location
  storage_class = var.storage_class
}


#cloud Composer Module

module "cloud_composer" {
  source = "../../modules/cloud_composer"
  
  project_id = var.project_id
  name       = var.composer_name
  region     = var.region
  network    = var.network
  subnetwork = var.subnetwork

  image_version     = var.image_version
  # python_version    = var.python_version
  environment_size  = var.environment_size

  pypi_packages        = var.pypi_packages
  env_variables        = var.env_variables
  airflow_overrides    = var.airflow_overrides

  enable_master_authorized_networks = var.enable_master_authorized_networks
  master_authorized_networks        = var.master_authorized_networks
  webserver_allowed_cidrs           = var.webserver_allowed_cidrs
}
