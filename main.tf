resource "google_storage_bucket" "static" {
  name          = "test-new-bucket-ewa-${var.environment}"
  location      = "US"
  storage_class = "COLDLINE"

  uniform_bucket_level_access = true
}
