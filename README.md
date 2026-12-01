# Terraform Enterprise Foundation (IaC)

Infrastructure as Code that bootstraps the foundational configuration of a
Terraform Enterprise (TFE) instance.

## What it manages

- Organizations
- Projects
- Workspaces
- VCS integration (GitHub)
- Variable Sets (including AWS dynamic credentials variables)
- Sentinel Policy Sets

## Prerequisites

### Terraform Enterprise
- TFE instance installed and reachable
- API token with permissions to manage the resources above
- Terraform CLI

### AWS (OIDC / dynamic provider credentials)
- OIDC identity provider in AWS pointing to the TFE hostname
- IAM role(s) with a trust policy that validates at least the audience
  (`aud`) and the TFE organization name (`sub`)

### GitHub (VCS)
- TODO: connection method (OAuth client or GitHub App)
- Access to the repositories that contain the Terraform modules

## Usage

1. Copy the example variables file and adjust it to your environment:
   `cp terraform.tfvars.example terraform.tfvars`
2. Run `terraform init`.
3. Run `terraform plan` and review the changes.
4. Run `terraform apply`.

See [terraform.tfvars.example](./terraform.tfvars.example) for all
available variables.


