resource "azurerm_resource_group" "rg" {
  for_each = var.rgmo
  name     = each.value.rg_name
  location = each.value.location

}

resource "azurerm_storage_account" "stg" {
  name                     = "dharmstorage01"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.example.rg.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

}