provider "google" {
  project     = var.project_id
  region      = var.region
}

terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 6.13.0, < 7.0.0"
    }
  }
  backend "gcs" {
    bucket  = "tf-bucket-731571"
    prefix  = "terraform/state"
  }
}

module "state_bucket" {
  source      = "./modules/storage"
  
  # Pass variables to the module
  bucket_name   = "tf-bucket-731571"
  location      = "US"
  force_destroy = true
}

module "vpc-lab" {
  source       = "terraform-google-modules/network/google"
  version      = "10.0.0"
  project_id   = var.project_id
  network_name = "tf-vpc-128667"
  
  # Requirement: Use a global routing mode
  routing_mode = "GLOBAL"
  
  # Optional: You can keep MTU if required by your lab environment, 
  # but it's safe to leave out if not strictly mentioned.
  mtu          = 1460 

  subnets = [
    {
      subnet_name   = "subnet-01"
      subnet_ip     = "10.10.10.0/24"
      subnet_region = var.region # Hardcoded to ensure compliance with the prompt
    },
    {
      subnet_name   = "subnet-02"
      subnet_ip     = "10.10.20.0/24"
      subnet_region = var.region # Hardcoded to ensure compliance with the prompt
    }
  ]
}

resource "google_compute_firewall" "tf-firewall" {
  name    = "tf-firewall"
  network = module.vpc-lab.network_name

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
}

module "instances" {
  source = "./modules/instances"

  instances = {
    vm1 = {
      name         = "tf-instance-1"
      machine_type = "e2-standard-2"
      network      = "tf-vpc-128667"
      subnet       = "subnet-01"
    }

    vm2 = {
      name         = "tf-instance-2"
      machine_type = "e2-standard-2"
      network      = "tf-vpc-128667"
      subnet       = "subnet-02"
    }
  }
}