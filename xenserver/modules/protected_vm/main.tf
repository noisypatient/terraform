resource "xenserver_vm" "this" {
  name_label        = var.name_label
  template_name     = var.template_name
  static_mem_max    = var.static_mem_max
  vcpus             = var.vcpus
  network_interface = var.network_interface
  lifecycle {
    prevent_destroy = true
  }
}

terraform {
  required_providers {
    xenserver = {
      source = "xenserver/xenserver"
    }
  }
}