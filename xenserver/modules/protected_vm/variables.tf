variable "name_label" {
  type = string
}

variable "template_name" {
  type = string
}

variable "static_mem_max" {
  type = number
}

variable "vcpus" {
  type = number
}

variable "network_interface" {
  type = list(object({
    network_uuid = string
    device       = number
    mac          = optional(string)
  }))
}

