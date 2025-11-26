#!/usr/bin/env bash
set -euo pipefail

ENV=${1:-dev}
pushd "terraform/envs/$ENV" >/dev/null
terraform fmt -recursive
terraform init -backend=false
terraform validate || { echo "Terraform validate failed"; exit 1; }
popd >/dev/null

echo "Terraform validation passed for env: $ENV"
