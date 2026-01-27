# import {
#   to = azurerm_resource_group.resg
#   id = "/subscriptions/007b6c5d-f78b-4f1e-9e29-62e35491b0e9/resourcegroups/hell"
# }

# resource "azurerm_resource_group" "resg" {
#   name = "hell"
#   location = "central india"
  
# }


# resource "azurerm_storage_account" "std-1" {
#   name = "trsted"
#   location = "central india"
#   resource_group_name = "hell"
#   account_tier = "Standard"
#   account_replication_type = "LRS"
#   depends_on = [ azurerm_resource_group.resg ]
  
# }