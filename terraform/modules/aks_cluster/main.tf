resource "azurerm_kubernetes_cluster" "this" {
  name                = "${var.project_prefix}-aks"
  location            = var.location
  resource_group_name = var.resource_group_name

  default_node_pool {
    name       = "default"
    node_count = var.node_count
    vm_size    = var.node_vm_size
  }

  identity {
    type = "SystemAssigned"
  }
}

output "aks_cluster_id" {
  value = azurerm_kubernetes_cluster.this.id
}
