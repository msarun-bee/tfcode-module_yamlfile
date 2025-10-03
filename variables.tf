variable "environment" {}
variable "rg_name" {}
variable "location" {}
variable "vnet_name" {}
variable "vnet_address_space" { type = list(string) }
variable "subnet_name" {}
variable "subnet_prefix" {}
variable "storage_account_name" {}
variable "vm_name" {}
variable "admin_username" {}
variable "admin_password" {}

# Backend for state
variable "backend_rg" {}
variable "backend_storage" {}
variable "backend_container" {}
