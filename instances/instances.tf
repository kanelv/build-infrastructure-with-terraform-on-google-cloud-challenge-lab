resource "google_compute_instance" "vm" {
  for_each = var.instances

  name         = each.value.name
  machine_type = each.value.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-11-bullseye-v20260528"
    }
  }

  network_interface {
    # Update this to your requirement's VPC name
    network    = each.value.network
    
    # Dynamically map the subnet from your for_each loop
    subnetwork = each.value.subnet

    access_config {
      // Ephemeral public IP
    }
  }

  metadata_startup_script = <<-EOT
        #!/bin/bash
    EOT
  allow_stopping_for_update = true
}