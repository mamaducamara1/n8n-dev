# WordPress GCP Init

Infrastructure for WordPress on GCP using Compute Engine and Cloud SQL.

## Prerequisites
- Terraform >= 1.0
- GCP Project with Billing enabled
- Authenticated `gcloud` CLI

## Deployment
1. Initialize: `terraform init`
2. Plan: `terraform plan -var="project_id=YOUR_PROJECT_ID"`
3. Apply: `terraform apply -var="project_id=YOUR_PROJECT_ID"`

## Security Notes
- Database is isolated in a private subnet with no public IP.
- Compute node uses least-privilege service account.
- Secrets managed via Google Secret Manager.
