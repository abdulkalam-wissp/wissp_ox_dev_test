variable "name" {
  type = string
}

variable "region" {
  type = string
}

variable "network" {
  type = string
}

variable "subnetwork" {
  type = string
}

variable "image_version" {
  type = string
}

# variable "python_version" {
#   type    = string
#   default = "3"
# }

variable "environment_size" {
  type    = string
  default = "ENVIRONMENT_SIZE_MEDIUM"
}

variable "airflow_overrides" {
  type    = map(string)
  default = {}
}

variable "pypi_packages" {
  type    = map(string)
  default = {}
}

variable "env_variables" {
  type    = map(string)
  default = {}
}

variable "webserver_allowed_cidrs" {
  type = list(object({
    value       = string
    description = string
  }))
  default = []
}

variable "enable_master_authorized_networks" {
  type    = bool
  default = false
}

variable "master_authorized_networks" {
  type = list(object({
    cidr = string
    name = string
  }))
  default = []
}

#for SA 
variable "project_id" {
  type = string
}