#bucket variables

project_id    = "cloudteam-490409"
location      = "us-central1"
bucket_name   = "abdul-terraform-dev-test-bucket2"
storage_class = "STANDARD"


# Cloud Composer variables

composer_name  = "dev-composer-01"
network        = "default"
subnetwork     = "default"

# Composer Image version
image_version = "composer-3-airflow-3.1.7"

# Optional Airflow stuff
# python_version   = "3"
environment_size = "ENVIRONMENT_SIZE_MEDIUM"

# Empty maps allowed
airflow_overrides = {}
pypi_packages     = {}
env_variables     = {}

# Allow all access to Web UI (for test)
webserver_allowed_cidrs = [
  {
    value       = "0.0.0.0/0"
    description = "Allow all"
  }
]

# Disable master authorized networks
enable_master_authorized_networks = false
master_authorized_networks        = []