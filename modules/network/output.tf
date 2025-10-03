
# Subnet ID for VM module
output "subnet_id" {
  value = azurerm_subnet.subnet.id
}

# NSG ID 
output "nsg_id" {
  value = azurerm_network_security_group.nsg.id
}

# VNet ID (optional)
output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}
