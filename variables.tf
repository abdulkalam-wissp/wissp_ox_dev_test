variable "project_id" {}
variable "region" {}
variable "environment" {}

# Optional vars retained to avoid warnings
variable "tfe_organization_name" {}
variable "stack" {}
variable "parent_workspace_name" {}
variable "cluster_bootstrapper_image_tag" {}
variable "cluster_bootstrapper_overlay" {}
variable "instance_number" {}
variable "github_token" { default = null }
variable "gcp_credentials" { default = null }
variable "google_project" { default = null }
variable "google_region" { default = null }
