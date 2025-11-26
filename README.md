Azure-IAC

A minimal, beginner-friendly Terraform repository for Azure data pipeline infrastructure — modeled after the `AWS-IAC` repo so teams can reuse the same learning flow.

## 📁 Repository Structure

```
azure-iac/
├── README.md
├── LICENSE
├── .gitignore (optional)
├── terraform/
│   ├── global/
│   │   ├── providers.tf            # Azure provider configuration (azurerm)
│   │   └── versions.tf             # Terraform version constraints
│   ├── modules/
│   │   ├── network/                # VNet, subnets
│   │   ├── storage_account/        # Storage accounts & containers (state/data)
│   │   ├── aks_cluster/            # AKS cluster skeleton
│   │   ├── key_vault/              # Key Vault for secrets
│   │   ├── sql_server/             # Azure SQL Server module
│   │   ├── monitoring/             # Log Analytics workspace
│   │   └── (placeholders)          # e.g., data_factory, databricks, synapse
│   ├── envs/
│   │   ├── dev/                    # Dev environment: sample composition
│   │   ├── qa/                     # QA environment (copy dev & adjust)
│   │   └── prod/                   # Prod environment (copy dev & adjust)
│   
├── ci-cd/
│   ├── github-actions/             # GitHub Actions workflows (terraform plan/apply)
│   └── jenkins/                    # Jenkinsfile example
├── scripts/
│   ├── bootstrap_backend.sh        # Create storage account + container for remote state
│   └── validate_terraform.sh       # Run fmt/init/validate for an env
└── docs/
	├── architecture-diagram.md
	├── modules-overview.md
	└── how-to-use.md
```

## 🚀 Quick Start - Step by step

### 1) Prerequisites

- Azure subscription
- Azure CLI (az) installed and configured
- Terraform >= 1.0 installed

### 2) Authenticate to Azure

- Interactive (local dev):

```bash
az login
```

- Service Principal (CI): create and store JSON in your CI secret `AZURE_CREDENTIALS`:

```bash
az ad sp create-for-rbac --name "iac-ci" --role Contributor --sdk-auth
# copy the resulting JSON into GH Actions secret AZURE_CREDENTIALS
```

### 3) (Optional) Bootstrap remote state backend

Run the helper to create a resource group, storage account and container for Terraform state (recommended for team use):

```bash
LOCATION=eastus RESOURCE_GROUP=tfstate-rg ./scripts/bootstrap_backend.sh
```

This script prints the storage account and container names — use them to update `terraform/envs/*/backend.tf` or keep them in CI variables.

### 4) Configure backend for each environment

Edit `terraform/envs/*/backend.tf` and replace placeholders with the resource group, storage account and container created above. Example fields:

- `resource_group_name`
- `storage_account_name`
- `container_name`
- `key` (a unique state file per env, e.g., `dev.terraform.tfstate`)

### 5) Validate & format locally (fast check)

Run the repo helper which runs `terraform fmt` and `terraform validate` for the chosen env:

```bash
./scripts/validate_terraform.sh dev
```

### 6) Initialize and apply an environment

From the environment folder (example: `dev`):

```bash
cd terraform/envs/dev
terraform init
terraform plan -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```

### 7) CI/CD (recommended)

- GitHub Actions: configure `AZURE_CREDENTIALS` secret with the service principal JSON.
- Jenkins: set `AZURE_CLIENT_ID`, `AZURE_CLIENT_SECRET`, `AZURE_TENANT_ID` and `AZURE_SUBSCRIPTION_ID` in the job credentials.

Include a `terraform plan` check in CI before `apply` and require human approval for production.

## ✨ Features (Implemented)

- ✅ **Network Module** - VNet and subnets
- ✅ **Storage Account** - Storage account + container (state/data)
- ✅ **AKS Module** - Basic AKS cluster
- ✅ **Key Vault** - Basic Key Vault
- ✅ **Monitoring** - Log Analytics workspace

## 📦 Placeholders (For Learning / Future Work)

- Azure Data Factory (data orchestration)
- Databricks / HDInsight (big data compute)
- Azure Synapse (analytics)
- Cosmos DB (NoSQL)

These are included as placeholders in `terraform/modules/` for you to extend.

## 🛠️ Quick checklist before applying

1. Replace backend placeholders in `terraform/envs/*/backend.tf`.
2. Confirm `*.tfvars` values (resource names, prefixes, secrets not committed).
3. Run `./scripts/validate_terraform.sh <env>`.
4. Run `terraform plan` and review changes before `apply`.

## 🧪 Validation

Run formatting and validation for an env:

```bash
./scripts/validate_terraform.sh dev
```

## 📖 Learning Path

1. Start with the **dev environment** — simplest composition using network + storage.
2. Explore the **network** and **storage** modules — foundational building blocks.
3. Add **AKS** and **Key Vault** modules to deploy workloads.
4. Extend placeholder modules (Data Factory, Synapse) as you need more data capabilities.

## 🤝 Contributing

This is a learning scaffold. Contributions welcome:
- Add/complete modules
- Improve documentation
- Add CI validations (plan checks)

## 📄 License

MIT License - see `LICENSE`

## 💡 Tips

- Keep costs low in dev: use small VM sizes and limited node counts.
- Always run `terraform plan` before `apply`.
- Use remote state and separate subscriptions/resource groups per environment.
- Never commit secrets; use Key Vault or CI secrets.

---

Built to mirror the `AWS-IAC` learning flow for teams migrating to or learning Azure + Terraform.


 Azure-IAC (Infrastructure as Code)

A minimal, beginner-friendly Terraform repository for Azure data pipeline infrastructure — modeled after the `AWS-IAC` repo so teams can reuse the same learning flow.

## 📁 Repository Structure

```
azure-iac/
├── README.md
├── LICENSE
├── .gitignore (optional)
├── terraform/
│   ├── global/
│   │   ├── providers.tf            # Azure provider configuration (azurerm)
│   │   └── versions.tf             # Terraform version constraints
│   ├── modules/
│   │   ├── network/                # VNet, subnets
│   │   ├── storage_account/        # Storage accounts & containers (state/data)
│   │   ├── aks_cluster/            # AKS cluster skeleton
│   │   ├── key_vault/              # Key Vault for secrets
│   │   ├── sql_server/             # Azure SQL Server module
│   │   ├── monitoring/             # Log Analytics workspace
│   │   └── (placeholders)          # e.g., data_factory, databricks, synapse
│   ├── envs/
│   │   ├── dev/                    # Dev environment: sample composition
│   │   ├── qa/                     # QA environment (copy dev & adjust)
│   │   └── prod/                   # Prod environment (copy dev & adjust)
│   
├── ci-cd/
│   ├── github-actions/             # GitHub Actions workflows (terraform plan/apply)
│   └── jenkins/                    # Jenkinsfile example
├── scripts/
│   ├── bootstrap_backend.sh        # Create storage account + container for remote state
│   └── validate_terraform.sh       # Run fmt/init/validate for an env
└── docs/
	├── architecture-diagram.md
	├── modules-overview.md
	└── how-to-use.md
```

## 🚀 Quick Start

### Prerequisites
- Azure subscription
- Azure CLI (az)
- Terraform >= 1.0

### Deploy Dev Environment