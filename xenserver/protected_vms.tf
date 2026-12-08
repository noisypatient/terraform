module "protected_vm" {
  source   = "./modules/protected_vm"
  for_each = var.protected_vms

  name_label     = each.key
  template_name  = each.value.template_name
  static_mem_max = each.value.static_mem_max
  vcpus          = each.value.vcpus
  network_interface = [
    for device, nic in each.value.nics : {
      network_uuid = local.networks[nic.network_name_label]
      device       = tostring(device)
      mac          = nic.mac
    }
  ]
}