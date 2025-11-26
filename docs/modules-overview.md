# Modules Overview

This folder lists common modules provided by the scaffold. Each module contains `main.tf`, `variables.tf` and `outputs.tf`.

Suggested modules:

- `network/` - virtual network, subnets, NSGs
- `storage_account/` - storage accounts and containers for state and data
- `aks_cluster/` - managed Kubernetes cluster configuration
- `key_vault/` - secrets management
- `sql_server/` - Azure SQL Server and databases
- `cosmosdb/` - Cosmos DB instances
- `monitoring/` - Log Analytics workspace and diagnostic settings

Add or remove modules depending on project needs.
