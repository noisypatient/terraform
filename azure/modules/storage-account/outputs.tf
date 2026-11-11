output "name" {
  value = azurerm_storage_account.this.name
}

output "location" {
  value = azurerm_storage_account.this.location
}

output "resource_group_name" {
  value = azurerm_storage_account.this.resource_group_name
}

output "account_replication_type" {
  value = azurerm_storage_account.this.account_replication_type
}

output "account_tier" {
  value = azurerm_storage_account.this.account_tier
}
