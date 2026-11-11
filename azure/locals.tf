locals {
  vnet_peerings = flatten([
    for vnet_name, vnet in var.vnets : [
      for local_vnet, remote_vnet in vnet.remote_vnet_peering : {
        local_vnet  = vnet_name
        remote_vnet = remote_vnet
      }
    ]
  ])

  subnet_nsg_associations = flatten([
    for vnet_name, vnet in var.vnets : [
      for subnet_name, subnet in vnet.subnets : {
        vnet_name   = vnet_name
        subnet_name = subnet_name
        nsg_name    = subnet.nsg_subnet_association
      }
    ]
  ])
}