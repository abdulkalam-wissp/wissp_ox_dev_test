locals {
  composer_image = "composer-2.9.2-airflow-2.9.1"
}

resource "google_service_account" "composer" {
  account_id   = "composer-${var.environment}"
  display_name = "Composer Service Account"
}

resource "google_storage_bucket" "composer_bucket" {
  name     = "${var.project_id}-composer-${var.environment}"
  location = var.region

  uniform_bucket_level_access = true
}

resource "google_composer_environment" "composer" {
  provider = google-beta
  name     = "composer-${var.environment}"
  project  = var.project_id
  region   = var.region

  storage_config {
    bucket = google_storage_bucket.composer_bucket.name
  }

  config {
    software_config {
      image_version = local.composer_image
      airflow_config_overrides = {
        core-dags_are_paused_at_creation = "True"
      }
    }

    node_config {
      service_account = google_service_account.composer.email
    }

    environment_size = "ENVIRONMENT_SIZE_MEDIUM"
  }
}
