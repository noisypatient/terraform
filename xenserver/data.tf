data "xenserver_network" "networks" {
  for_each = toset(flatten([
    for vm in concat(
      values(var.vms),
      values(var.protected_vms)
      ) : [
      for nic in values(vm.nics) : nic.network_name_label
    ]
  ]))

  name_label = each.value
}