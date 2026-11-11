module "vnet" {
  source   = "./modules/vnet"
  for_each = var.vnets

  vnet_name           = each.key
  resource_group_name = each.value.resource_group_name
  vnet_location       = var.resource_groups[each.value.resource_group_name].location
  address_space       = each.value.address_space
  subnets             = each.value.subnets
  network_security_group_ids = {
    for name, nsg in module.nsg :
    name => nsg.id
  }

}