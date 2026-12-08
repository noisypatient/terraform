output "requested_macs" {
  value = {
    for name, vm in var.vms :
    name => {
      for device, nic in vm.nics :
      device => nic.mac
    }
  }
}