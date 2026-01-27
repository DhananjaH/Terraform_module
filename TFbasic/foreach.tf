# //// Variable define /////

# variable "st_bl" {
#     type = map(object({
#         resource_group_name= string
#         location= string
#         storageaccount= string
#         blobcontainer = string
#         bolbfile = string
#     }))

#     default = {
#       "rg-1" = {
#         resource_group_name ="srg"
#         location ="south india"
#         storageaccount ="stdrf1"
#         blobcontainer ="blbc1"
#         bolbfile = "main.tf"
        
#       },

#       "rg-2"={
#         resource_group_name ="srg2"
#         location ="south india"
#         storageaccount ="stdrf2"
#         blobcontainer ="blbc2"
#         bolbfile ="count.tf"
#       }
#     }
  
# }


# /// Resource Group  ////
# resource "azurerm_resource_group" "rgs" {

#    for_each = var.st_bl
#   name = each.value.resource_group_name
#   location = each.value.location
#   }

# //// Storage account ///
# resource "azurerm_storage_account" "strd-1" {

#   for_each = var.st_bl
#   name = each.value.storageaccount
#   resource_group_name = each.value.resource_group_name
#   location = each.value.location
#   account_tier = "Standard"
#   account_replication_type = "LRS"

#   depends_on = [ azurerm_resource_group.rgs ]
# }

# ///// Container /////
# resource "azurerm_storage_container" "strg1" {
#   for_each = var.st_bl
#   name = each.value.blobcontainer
#   storage_account_name = each.value.storageaccount
#   container_access_type = "blob"

#   depends_on = [ azurerm_storage_account.strd-1 ]
# }

# ///// Blob file upload /////

# resource "azurerm_storage_blob" "blb" {
#   for_each = var.st_bl
#   name = "${each.value.blobcontainer}.txt"
#   storage_account_name = each.value.storageaccount
#   storage_container_name = each.value.blobcontainer
#   type = "Block"
#   source = each.value.bolbfile
#   depends_on = [ azurerm_storage_container.strg1 ]
# }