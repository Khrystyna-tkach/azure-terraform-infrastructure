variable "resource_group_name" {
  type    = string
  default = "mate-azure-task-12"
}

variable "location" {
  type    = string
  default = "denmarkeast"
}

variable "resource_group_location" {
  type    = string
  default = null
}

variable "virtual_network_name" {
  type    = string
  default = "vnet"
}

variable "vnet_address_prefix" {
  type    = string
  default = "10.0.0.0/16"
}

variable "subnet_name" {
  type    = string
  default = "default"
}

variable "subnet_address_prefix" {
  type    = string
  default = "10.0.0.0/24"
}

variable "network_security_group_name" {
  type    = string
  default = "defaultnsg"
}

variable "public_ip_address_name" {
  type    = string
  default = "linuxboxpip"
}

variable "dns_label" {
  type    = string
  default = "matetask"
}

variable "vm_name" {
  type    = string
  default = "matebox"
}

variable "vm_size" {
  type    = string
  default = "Standard_B1s"
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}

variable "ssh_key_public" {
  type = string
}

variable "storage_account_name_prefix" {
  type    = string
  default = "matetask"
}

variable "storage_container_name" {
  type    = string
  default = "task-artifacts"
}

variable "repository_url" {
  description = "GitHub repository URL"
  type        = string
}