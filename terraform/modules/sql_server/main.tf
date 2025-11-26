resource "azurerm_sql_server" "this" {
  name                         = "${var.project_prefix}-sqlsrv"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = var.admin_login
  administrator_login_password = var.admin_password
}

output "sql_server_name" {
  value = azurerm_sql_server.this.name
}
