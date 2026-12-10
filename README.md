# boutique-infra

Terraform for the GCP e-commerce platform (Online Boutique on GKE).

## What this repo owns
- VPC, subnet, Cloud NAT and firewall rules
- Private GKE cluster
- Artifact Registry
- SonarQube VM
- Remote state bucket (bootstrap)

## What this repo must not contain
- Application code (see boutique-app)
- Kubernetes manifests (see boutique-gitops)
- Secrets, key files or Terraform state

## Decisions
| Item | Value |
| --- | --- |
| Project ID | boutique-517315 |
| Region / zone | asia-south1 / asia-south1-a |
| Terraform | 1.6 or newer |
| State | GCS bucket, prefix boutique/dev |
| Auth | Terraform impersonates a service account, no key files |

## Layout (planned)
- bootstrap/ : creates the state bucket, run once
- envs/dev/  : the main infrastructure

## Workflow
Branch, pull request, review the terraform plan, merge, apply.
