
resource "azurerm_virtual_network" "this" {
  name                = var.vnet_name
  location            = var.vnet_location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
}

resource "azurerm_subnet" "this" {
  for_each = var.subnets

  name                 = each.key
  resource_group_name  = var.resource_group_name
  address_prefixes     = each.value.address_prefixes
  virtual_network_name = azurerm_virtual_network.this.name

}

resource "azurerm_subnet_network_security_group_association" "this" {
  for_each = {
    for subnet_name, subnet in var.subnets :
    subnet_name => subnet.nsg_subnet_association
  }

  subnet_id = azurerm_subnet.this[each.key].id

  network_security_group_id = var.network_security_group_ids[each.value]
}