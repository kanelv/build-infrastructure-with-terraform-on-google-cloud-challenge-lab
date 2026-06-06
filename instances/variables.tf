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

variable "project_id" {
  description = "The project ID to deploy the infrastructure in"
  default     = "qwiklabs-gcp-01-cd4f358eae2a"
}

variable "instances" {
  type = map(object({
    name         = string
    machine_type = string
    network      = string
    subnet       = string
  }))
}