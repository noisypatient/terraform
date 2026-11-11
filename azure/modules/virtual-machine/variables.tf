# VM variables
variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "size" {
  type = string
}

variable "os_disk" {
  type = object({
    name                 = string
    storage_account_type = string
    caching              = string
  })
}

variable "admin_username" {
  type      = string
  sensitive = true
}

variable "admin_password" {
  type      = string
  sensitive = true
}

variable "location" {
  type = string
}

variable "source_image_reference" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
}

# NIC variables
variable "nic_name" {
  type = string
}

variable "ip_configuration" {
  type = object({
    name                          = string
    subnet_id                     = string
    private_ip_address_allocation = string
    public_ip_address_id          = optional(string)
  })
}

variable "public_ip_address_id" {
  type    = string
  default = null
}