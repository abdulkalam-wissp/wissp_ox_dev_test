locals {
  base_views = toset([
    "ox-deal-prod.troubleshooting.troubleshooting_upshot_codes"
  ])
}

resource "google_bigquery_dataset" "deal_health_score_views" {
  dataset_id = "deal_health_score_views"
  project    = var.project_id
}

resource "google_bigquery_table" "views" {
  for_each   = local.base_views
  project    = var.project_id
  dataset_id = google_bigquery_dataset.deal_health_score_views.dataset_id
  table_id   = replace(join("_", slice(split(".", each.value), 1, 3)), ".", "_")

  view {
    query          = "SELECT * FROM ${each.value}"
    use_legacy_sql = false
  }
}
