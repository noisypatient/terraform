module "azurerm_linux_virtual_machine" {
  source   = "./modules/virtual-machine"
  for_each = var.vms

  name                = each.key
  resource_group_name = each.value.resource_group_name
  location            = module.azurerm_resource_group[each.value.resource_group_name].location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = each.value.admin_password

  nic_name = "${each.key}-nic1"

  os_disk = {
    name                 = "${each.key}-disk1"
    storage_account_type = each.value.os_disk.storage_account_type
    caching              = each.value.os_disk.caching
  }

  source_image_reference = each.value.source_image_reference

  ip_configuration = {
    name                          = "internal"
    private_ip_address_allocation = each.value.private_ip_address_allocation
    subnet_id                     = module.vnet[each.value.vnet_name].subnets_ids[each.value.subnet_name]
    public_ip_address_id = (
      each.value.create_public_ip
      ? module.public-ip[each.key].id
      : null
    )
  }

}
