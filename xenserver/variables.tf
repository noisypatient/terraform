variable "xenserver_host" {
  type = string
}

variable "xenserver_username" {
  type      = string
  sensitive = true
  ephemeral = true
}

variable "xenserver_password" {
  type      = string
  sensitive = true
  ephemeral = true
}

variable "vms" {
  type = map(object({
    template_name  = string
    static_mem_max = number
    vcpus          = number
    nics = map(object({
      network_name_label = string
      mac                = optional(string)
    }))
  }))
}

variable "protected_vms" {
  type = map(object({
    template_name  = string
    static_mem_max = number
    vcpus          = number
    nics = map(object({
      network_name_label = string
      mac                = optional(string)
    }))
  }))
}