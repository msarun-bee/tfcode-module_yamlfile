terraform {
  required_version = ">= 1.3.0"

  backend "azurerm" {
    resource_group_name  = var.backend_rg
    storage_account_name = var.backend_storage
    container_name       = var.backend_container
    key                  = "${var.environment}.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}

# Network
module "network" {
  source              = "./modules/network"
  rg_name             = var.rg_name
  location            = var.location
  vnet_name           = var.vnet_name
  vnet_address_space  = var.vnet_address_space
  subnet_name         = var.subnet_name
  subnet_prefix       = var.subnet_prefix
}

# Storage
module "storage" {
  source              = "./modules/storage"
  rg_name             = var.rg_name
  location            = var.location
  storage_account_name = var.storage_account_name
}

# VM
module "vm" {
  source              = "./modules/vm"
  rg_name             = var.rg_name
  location            = var.location
  vm_name             = var.vm_name
  subnet_id           = module.network.subnet_id
  admin_username      = var.admin_username
  admin_password      = var.admin_password
}
