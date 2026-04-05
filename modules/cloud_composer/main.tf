resource "google_service_account" "composer_sa" {
  account_id   = "${var.name}-sa"
  display_name = "Service Account for Composer ${var.name}"
}
#added IAM role for service account
# resource "google_project_iam_member" "composer_worker_role" {
#   project = var.project_id
#   role    = "roles/composer.worker"
#   member  = "serviceAccount:${google_service_account.composer_sa.email}"
# }

resource "google_composer_environment" "composer" {
  name   = var.name
  region = var.region

  config {
    environment_size = var.environment_size

    # Composer 3 does NOT allow machine_type or python_version
    node_config {
      network     = var.network
      subnetwork  = var.subnetwork
      service_account = google_service_account.composer_sa.email
    }

    software_config {
      # Composer 3 always uses Python3 ― remove python_version
      image_version = var.image_version

      airflow_config_overrides = var.airflow_overrides
      pypi_packages            = var.pypi_packages
      env_variables            = var.env_variables
    }

    master_authorized_networks_config {
      enabled = var.enable_master_authorized_networks

      dynamic "cidr_blocks" {
        for_each = var.master_authorized_networks
        content {
          cidr_block   = cidr_blocks.value.cidr
          display_name = cidr_blocks.value.name
        }
      }
    }

    web_server_network_access_control {
      dynamic "allowed_ip_range" {
        for_each = var.webserver_allowed_cidrs
        content {
          value       = allowed_ip_range.value.value
          description = allowed_ip_range.value.description
        }
      }
    }
  }
}

