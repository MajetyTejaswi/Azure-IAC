resource "azurerm_key_vault" "this" {
  name                        = "${var.project_prefix}-kv"
  location                    = var.location
  resource_group_name         = var.resource_group_name
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  sku_name                    = "standard"
  purge_protection_enabled    = false
}

data "azurerm_client_config" "current" {}

output "key_vault_id" {
  value = azurerm_key_vault.this.id
}
