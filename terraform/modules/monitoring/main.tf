resource "azurerm_log_analytics_workspace" "this" {
  name                = "${var.project_prefix}-law"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
}

output "law_id" {
  value = azurerm_log_analytics_workspace.this.id
}
