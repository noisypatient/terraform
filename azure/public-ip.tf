module "public-ip" {
  source = "./modules/public-ip"
  for_each = {
    for name, vm in var.vms :
    name => vm if vm.create_public_ip
  }

  name                = "${each.key}-pip"
  resource_group_name = each.value.resource_group_name
  location            = module.azurerm_resource_group[each.value.resource_group_name].location
}
