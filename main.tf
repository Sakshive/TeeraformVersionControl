resource "azurerm_resource_group" "appgrp2" {
  name     = "var.resource_group_name"
 location = var.location
}

resource "azurerm_storage_account" "storageAccount" {
  name                     = "systemstorage01010"
  resource_group_name      = "var.resource_group_name"
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
   depends_on = [
    azurerm_resource_group.appgrp2
  ]
}
resource "azurerm_storage_container" "scripts" {
  for_each = toset([ "data", "scripts", "logs" ])
  name                  = each.key
  storage_account_name  = azurerm_storage_account.storageAccount.name
  }
