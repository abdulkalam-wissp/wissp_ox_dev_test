output "bucket_name" {
  description = "Name of the bucket"
  value       = google_storage_bucket.this.name
}

output "bucket_self_link" {
  description = "Bucket self link"
  value       = google_storage_bucket.this.self_link
}