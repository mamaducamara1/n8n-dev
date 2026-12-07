# AWS Terraform Project

This project contains Infrastructure as Code (IaC) using Terraform for deploying AWS infrastructure.

## Prerequisites

- [Terraform](https://www.terraform.io/) (version >= 1.0.0)
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate credentials

## Variables

No custom variables are currently required beyond standard AWS region configuration.

## Deployment Commands

1. Initialize Terraform:
   ```bash
   terraform init
   ```

2. Plan the infrastructure:
   ```bash
   terraform plan
   ```

3. Apply the infrastructure:
   ```bash
   terraform apply
   ```

## Security Notes

- Follows the principle of least privilege.
- Do not store actual secrets or private keys in the repository.

## Warnings

- Review the Terraform plan carefully before applying changes to production environments.
