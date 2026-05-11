# Outputs the generated storage account name.
output "storage_account_name" {
  description = "Name of the Azure Storage Account."
  value       = azurerm_storage_account.main.name
}

# Outputs the storage account ID for reference.
output "storage_account_id" {
  description = "ID of the Azure Storage Account."
  value       = azurerm_storage_account.main.id
}
