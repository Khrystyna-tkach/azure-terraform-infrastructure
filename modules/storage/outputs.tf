output "storage_account_name" {
  value = azurerm_storage_account.main.name
}

output "storage_container_name" {
  value = azurerm_storage_container.artifacts.name
}

output "storage_account_primary_blob_endpoint" {
  value = azurerm_storage_account.main.primary_blob_endpoint
}

