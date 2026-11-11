module "nsg" {
  source   = "./modules/nsg"
  for_each = var.network_security_groups

  name                = each.key
  resource_group_name = each.value.resource_group_name
  location            = module.azurerm_resource_group[each.value.resource_group_name].location
  security_rules      = each.value.security_rules
}
