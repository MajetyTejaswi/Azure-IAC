# How to use Azure-IAC

1. Ensure you have Azure CLI and Terraform installed.
2. Authenticate to Azure:

   - Interactive: `az login`
   - Service principal (CI): set `AZURE_CLIENT_ID`, `AZURE_CLIENT_SECRET`, `AZURE_TENANT_ID` and configure `AZURE_SUBSCRIPTION_ID` in env or pipeline secrets.

3. Bootstrap Terraform remote state: edit `terraform/global/backend/*.tf` or run `scripts/bootstrap_backend.sh` to create storage account and container.

4. Open an environment folder, for example `terraform/envs/dev` and run:

   terraform init
   terraform plan -var-file=dev.tfvars
   terraform apply -var-file=dev.tfvars

5. Modules are stored in `terraform/modules/*` — implement or customize them before using in envs.
