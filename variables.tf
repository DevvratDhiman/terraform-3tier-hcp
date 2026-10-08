variable "project_name" {
  type = string
}
variable "location" {
  type = map(string)
}
variable "vnet_name" {
  type = string
}
variable "vnet_address_space" {
  type = string
}
variable "subnets" {
  type = map(object({
    address_prefix = string
  }))
}

#web
variable "public_ip_name" {
  type = string
}
variable "vm_size" {
  type = string
}

variable "admin_ssh_key" {
  type      = string
  sensitive = true
}

variable "private_key" {
  type      = string
  sensitive = true
}