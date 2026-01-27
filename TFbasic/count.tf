//Count///


# locals {
#   resource_group_name= "cntrs"
#   location = "south india"
# }

# resource "azurerm_resource_group" "GR-1" {
#   name = local.resource_group_name
#   location = local.location
  
# }

# resource "azurerm_storage_account" "sd-1" {
#     count = 2

#   name = "${count.index}cntsted"
#   location = local.location
#   resource_group_name = local.resource_group_name
#   account_tier = "Standard"
#   account_replication_type = "LRS"

#   depends_on = [ azurerm_resource_group.GR-1 ]
  
# }