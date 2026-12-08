protected_vms = {
  "gw@10.37.1.100" = {
    "template_name"  = "Template(Debian 13x64)"
    "static_mem_max" = 2 * 1024 * 1024 * 1024
    "vcpus"          = 2
    "nics" = {
      0 = {
        "network_name_label" = "Internal Network"
      }
      1 = {
        "network_name_label" = "Isolated Network"
      }
    }
  }
  "runner@10.37.34.20" = {
    "template_name"  = "Template(Debian 13x64)"
    "static_mem_max" = 2 * 1024 * 1024 * 1024
    "vcpus"          = 2
    "nics" = {
      0 = {
        "network_name_label" = "Isolated Network"
        "mac"                = "02:00:00:00:00:20"
      }
    }
  }
}

vms = {
  "k8s-cp01@10.37.34.10" = {
    "template_name"  = "Template(Debian 13x64)"
    "static_mem_max" = 4 * 1024 * 1024 * 1024
    "vcpus"          = 4
    "nics" = {
      0 = {
        "network_name_label" = "Isolated Network"
        "mac"                = "02:00:00:00:00:10"
      }
    }
  }
  "k8s-worker01@10.37.34.11" = {
    "template_name"  = "Template(Debian 13x64)"
    "static_mem_max" = 4 * 1024 * 1024 * 1024
    "vcpus"          = 2
    "nics" = {
      0 = {
        "network_name_label" = "Isolated Network"
        "mac"                = "02:00:00:00:00:11"
      }
    }
  }
  "k8s-worker02@10.37.34.12" = {
    "template_name"  = "Template(Debian 13x64)"
    "static_mem_max" = 4 * 1024 * 1024 * 1024
    "vcpus"          = 2
    "nics" = {
      0 = {
        "network_name_label" = "Isolated Network"
        "mac"                = "02:00:00:00:00:12"
      }
    }
  }
}