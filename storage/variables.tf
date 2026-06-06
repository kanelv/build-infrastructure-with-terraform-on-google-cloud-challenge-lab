variable "region" {
  description = "The region to deploy the infrastructure in"
  default     = "us-central1"
}

variable "zone" {
  description = "The zone to deploy the infrastructure in"
  default     = "us-central1-a"
}

variable "project_id" {
  description = "The project ID to deploy the infrastructure in"
  default     = "qwiklabs-gcp-01-cd4f358eae2a"
}

variable "bucket_name" {
  description = "The name of the Google Storage Bucket. Must be globally unique."
  type        = string
}

variable "location" {
  description = "The GCP location/region for the bucket."
  type        = string
  default     = "US" # Sets "US" as the default if not provided
}

variable "force_destroy" {
  description = "When deleting a bucket, this boolean option will delete all contained objects."
  type        = bool
  default     = true
}
