module "vnet_peering" {
  source = "./modules/vnet-peering"

  for_each = {
    for peering in local.vnet_peerings :
    "${peering.local_vnet}-${peering.remote_vnet}" => peering
  }

  name                      = "${each.value.local_vnet}-to-${each.value.remote_vnet}"
  resource_group_name       = module.vnet[each.value.local_vnet].resource_group_name
  virtual_network_name      = each.value.local_vnet
  remote_virtual_network_id = module.vnet[each.value.remote_vnet].vnet_id
}