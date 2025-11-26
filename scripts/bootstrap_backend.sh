#!/usr/bin/env bash
set -euo pipefail

# Bootstrap an Azure Storage account + container for Terraform remote state.
# Requires: az CLI logged in and subscription set.

LOCATION=${LOCATION:-eastus}
RESOURCE_GROUP=${RESOURCE_GROUP:-tfstate-rg}
STORAGE_ACCOUNT=${STORAGE_ACCOUNT:-tfstate$(date +%s | sha256sum | head -c 8)}
CONTAINER=${CONTAINER:-tfstate}

echo "Creating resource group $RESOURCE_GROUP in $LOCATION"
az group create -n "$RESOURCE_GROUP" -l "$LOCATION"

echo "Creating storage account $STORAGE_ACCOUNT"
az storage account create -n "$STORAGE_ACCOUNT" -g "$RESOURCE_GROUP" -l "$LOCATION" --sku Standard_LRS

KEY=$(az storage account keys list -g "$RESOURCE_GROUP" -n "$STORAGE_ACCOUNT" --query '[0].value' -o tsv)

echo "Creating container $CONTAINER"
az storage container create --name "$CONTAINER" --account-name "$STORAGE_ACCOUNT" --account-key "$KEY"

echo "Storage account and container created. Use storage account: $STORAGE_ACCOUNT and container: $CONTAINER in your backend config."
