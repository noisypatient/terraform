output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "vnet_name" {
  value = azurerm_virtual_network.this.name
}

output "subnets_ids" {
  value = {
    for name, subnet in azurerm_subnet.this :
    name => subnet.id
  }
}

output "resource_group_name" {
  value = azurerm_virtual_network.this.resource_group_name
}