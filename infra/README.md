# IaC fixtures (IAC-FERPA branch)

Scanner fixtures for **IaC Security** / checkov / kics on [C-C-CPD-Test](https://github.com/automationqa-testing/C-C-CPD-Test).

| Path | Format |
|------|--------|
| `terraform/main.tf` | Minimal Terraform (S3 + versioning) |
| `kubernetes/app.yaml` | Kubernetes Deployment + ClusterIP Service |

Not production infrastructure. Parent repo stays C/C++; this branch adds IaC-only test data under `infra/`.