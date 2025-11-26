Azure-IAC repository structure

Top-level layout (high level):

- `ci-cd/`
  - `github-actions/` - workflows to run terraform in Cloud (login to Azure, init, plan/apply)
  - `jenkins/` - Jenkinsfile example for CI
- `docs/` - architecture diagram and how-to guides
- `scripts/` - helper shell scripts to bootstrap backend and validate terraform
- `terraform/`
  - `global/` - provider & version pins
  - `envs/` - environment-specific roots (dev, qa, prod)
  - `modules/` - reusable Terraform modules (network, aks, storage, keyvault, sql, monitoring, etc.)

Use this file as a quick reference when navigating the repo.
