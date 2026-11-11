module "azurerm_storage_account" {
  source   = "./modules/storage-account"
  for_each = var.storage_accounts

  name                     = each.key
  resource_group_name      = each.value.resource_group_name
  account_tier             = each.value.account_tier
  location                 = var.resource_groups[each.value.resource_group_name].location
  account_replication_type = each.value.account_replication_type
}