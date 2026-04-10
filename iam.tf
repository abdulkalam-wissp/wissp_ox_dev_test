locals {
  wissp_ext_health_score_devs_group = "ox-external-wissp-health-score-developers@openx.com"
  performancers_group               = "performancers@openx.com"

  wissp_ext_health_score_devs_roles = {
    devint = toset([
      "roles/viewer",
      "roles/bigquery.jobUser",
      "roles/bigquery.dataEditor",
      "roles/cloudsql.editor",
      "roles/cloudsql.instanceUser",
      "roles/run.invoker",
      "roles/clouddeploy.approver"
    ])
    qa   = toset(["roles/viewer"])
    prod = toset(["roles/viewer"])
  }
}

resource "google_project_iam_member" "wissp_health_score_devs_permissions" {
  for_each = local.wissp_ext_health_score_devs_roles[var.environment]
  project  = var.project_id
  role     = each.value
  member   = "group:${local.wissp_ext_health_score_devs_group}"
}
