variable "azure_subscription_id" {
  type = string
}

variable "resource_groups" {
  description = "Azure Resource Group configuration"
  type = map(object({
    location = string
  }))
}

variable "vnets" {
  description = "Virtual Network configuration"

  type = map(object({
    resource_group_name = string
    address_space       = list(string)

    subnets = map(object({
      address_prefixes       = list(string)
      nsg_subnet_association = string
    }))
    remote_vnet_peering = list(string)
  }))
}


variable "storage_accounts" {
  type = map(object({
    resource_group_name      = string
    account_tier             = string
    account_replication_type = string
  }))
}

variable "network_security_groups" {
  type = map(object({
    resource_group_name = string
    security_rules = map(object({
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = optional(string)
      source_port_ranges         = optional(list(string))
      destination_port_range     = optional(string)
      destination_port_ranges    = optional(list(string))
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))

}

variable "vms" {
  type = map(object({
    resource_group_name           = string
    size                          = string
    vnet_name                     = string
    subnet_name                   = string
    private_ip_address_allocation = string
    create_public_ip              = bool
    os_disk = object({
      caching              = string
      storage_account_type = string
    })
    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
  }))
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}