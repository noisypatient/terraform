variable "vnet_name" {
  type        = string
  description = "VNet name"
}

variable "vnet_location" {
  type        = string
  description = "Vnet location"
}

variable "address_space" {
  type        = list(string)
  description = "VNet address space"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "subnets" {
  type = map(object({
    address_prefixes       = list(string)
    nsg_subnet_association = string
  }))
  description = "Subnet configuration"
}

variable "network_security_group_ids" {
  type        = map(string)
  description = "Map of network security group names to resource IDs"
}
