output "name" {
  description = "The name of resource group"
  value       = azurerm_resource_group.this.name
}

output "location" {
  description = "The location of resource group"
  value       = azurerm_resource_group.this.location
}

output "id" {
  description = "ID of resource group"
  value       = azurerm_resource_group.this.id
}