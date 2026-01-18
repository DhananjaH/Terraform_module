resource "random_string" "random" {
    length = 5
    upper = false
    special = false  
}


resource "azurerm_storage_account" "st-1" {
  name = "${var.storageaccount_name}${random_string.random.result}"
  resource_group_name = var.resourcegroup_name
  location = var.location
  account_tier = "Standard"
  account_replication_type = "LRS"
  
  depends_on = [ var.resourcegroup_name ]
}