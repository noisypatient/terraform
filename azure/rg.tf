module "azurerm_resource_group" {
  source   = "./modules/resource-group"
  for_each = var.resource_groups

  name     = each.key
  location = each.value.location
}