variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string

}

variable "location" {
  type = string
}

variable "security_rules" {
  type = map(object({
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

  validation {
    condition = alltrue([
      for rule in values(var.security_rules) :
      (rule.source_port_range != null) !=
      (rule.source_port_ranges != null)
    ])

    error_message = "Set only single parameter: source_port_range or source_port_ranges."
  }

  validation {
    condition = alltrue([
      for rule in values(var.security_rules) :
      (rule.destination_port_range != null) !=
      (rule.destination_port_ranges != null)
    ])

    error_message = "Set only single parameter: destination_port_range or destination_port_ranges."
  }
}