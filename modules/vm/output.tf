# Subnet ID for VM module
output "subnet_id" {
  value = azurerm_subnet.subnet.id
}


# Public IP (if you created a public IP)
output "vm_public_ip" {
  value = azurerm_network_interface.nic.private_ip_address
}

# NIC ID (optional)
output "nic_id" {
  value = azurerm_network_interface.nic.id
}

# VM ID
output "vm_id" {
  value = azurerm_windows_virtual_machine.vm.id
}

# VM Name
output "vm_name" {
  value = azurerm_windows_virtual_machine.vm.name
}
