# Challenge Lab: Build Infrastructure with Terraform on Google Cloud

## Task 1. Create the configuration files
```bash
terraform init
```

## Task 2. Initialize Terraform and apply the configuration

```bash
terraform import 'module.instances.google_compute_instance.vm["vm1"]' 'projects/qwiklabs-gcp-01-cd4f358eae2a/zones/us-central1-a/instances/tf-instance-1'

terraform import 'module.instances.google_compute_instance.vm["vm2"]' 'projects/qwiklabs-gcp-01-cd4f358eae2a/zones/us-central1-a/instances/tf-instance-2'
```

## Task 3. Configure a remote backend
```bash
terraform init -migrate-state
```

## Task 4. Modify and update infrastructure
```bash
terraform apply
```

## Task 5. Destroy resources
```bash
terraform apply
```

## Task 6. Use a module from the Registry

```
terraform state rm module.state_bucket.google_storage_bucket.bucket
terraform import module.state_bucket.google_storage_bucket.bucket tf-bucket-731571
terraform apply
```