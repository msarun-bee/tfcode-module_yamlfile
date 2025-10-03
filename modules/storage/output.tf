# Storage Account Name
output "storage_account_name" {
  value = azurerm_storage_account.storage.name
}

# Storage Account Primary Key (optional)
output "storage_account_primary_key" {
  value = azurerm_storage_account.storage.primary_access_key
}
