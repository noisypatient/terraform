resource_groups = {
  "rg01" = {
    location = "West US 3"
  }
  "rg02" = {
    location = "East US 2"
  }
  "rg03" = {
    location = "East US"
  }
}

vnets = {
  "vnet01" = {
    resource_group_name = "rg01"
    address_space       = ["10.1.0.0/16"]
    subnets = {
      web = {
        address_prefixes       = ["10.1.1.0/24"]
        nsg_subnet_association = "nsg_web01"
      }
      db = {
        address_prefixes       = ["10.1.2.0/24"]
        nsg_subnet_association = "nsg_db01"
      }
    }
    remote_vnet_peering = ["vnet02", "vnet03"]
  }
  "vnet02" = {
    resource_group_name = "rg02"
    address_space       = ["10.2.0.0/16"]
    subnets = {
      web = {
        address_prefixes       = ["10.2.1.0/24"]
        nsg_subnet_association = "nsg_web02"
      }
      db = {
        address_prefixes       = ["10.2.2.0/24"]
        nsg_subnet_association = "nsg_db02"
      }
    }
    remote_vnet_peering = ["vnet01"]
  }
  "vnet03" = {
    resource_group_name = "rg03"
    address_space       = ["10.3.0.0/16"]
    subnets = {
      web = {
        address_prefixes       = ["10.3.1.0/24"]
        nsg_subnet_association = "nsg_web03"
      }
      db = {
        address_prefixes       = ["10.3.2.0/24"]
        nsg_subnet_association = "nsg_db03"
      }
    }
    remote_vnet_peering = ["vnet01"]
  }
}


storage_accounts = {
  "storage01" = {
    resource_group_name      = "rg01"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
  "storage02" = {
    resource_group_name      = "rg02"
    account_tier             = "Standard"
    account_replication_type = "GRS"
  }
  "storage03" = {
    resource_group_name      = "rg03"
    account_tier             = "Standard"
    account_replication_type = "ZRS"
  }
}


network_security_groups = {
  "nsg_web01" = {
    resource_group_name = "rg01"
    security_rules = {
      "http_and_https" = {
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_ranges    = ["80", "443"]
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
  "nsg_web02" = {
    resource_group_name = "rg02"
    security_rules = {
      "http_and_https" = {
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_ranges    = ["80", "443"]
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }

  "nsg_web03" = {
    resource_group_name = "rg03"
    security_rules = {
      "http_and_https" = {
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_ranges    = ["80", "443"]
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
  "nsg_db01" = {
    resource_group_name = "rg01"
    security_rules      = {}
  }
  "nsg_db02" = {
    resource_group_name = "rg02"
    security_rules      = {}
  }

  "nsg_db03" = {
    resource_group_name = "rg03"
    security_rules      = {}
  }
}

vms = {
  "vm01" = {
    resource_group_name           = "rg01"
    size                          = "Standard_D2ls_v7"
    vnet_name                     = "vnet01"
    subnet_name                   = "web"
    private_ip_address_allocation = "Dynamic"
    create_public_ip              = true
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    }
  }
  "vm02" = {
    resource_group_name           = "rg01"
    size                          = "Standard_D2ls_v7"
    vnet_name                     = "vnet01"
    subnet_name                   = "db"
    private_ip_address_allocation = "Dynamic"
    create_public_ip              = true
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts-gen2"
      version   = "latest"
    }
  }
}
