output "bucket_url" {
  description = "The base URL of the created bucket."
  value       = google_storage_bucket.bucket.url
}

output "bucket_name" {
  description = "The name of the created bucket."
  value       = google_storage_bucket.bucket.name
}