
# //////Variable ////

# variable "security_rule" {
#     type = map(object({
#       name = string
#       priority= number
#       destination_port_range =string
    

#     }))

#     default = {
#       "rule1" = {
#             name ="RDP-Allow"
#             priority =1001
#             destination_port_range ="3389"
        
#       },
#       "rule2" ={
#         name ="Internet"
#         priority ="1003"
#         destination_port_range ="80"
#       }
#     }
  
# }

# variable "resource_group" {
#   type = map(object({
#     resource_group_name = string
#     location = string
#     storageaccount = string
#     blobcontainer = string
#     blobfile = string

#   }))

#   default = {
#     "rg-1" = {
#       resource_group_name = "rg23"
#       location = "East us"
#       storageaccount = "tge445"
#       blobcontainer = "data"
#       blobfile = "/Users/dhananjay/Downloads/terraform/count.tf"
      
#     }

#     "rg-2" = {
#       resource_group_name = "rg2343"
#       location = "central india"
#       storageaccount = "tge443er5"
#       blobcontainer = "datart"
#       blobfile = "/Users/dhananjay/Downloads/terraform/count.tf"
      
#     }

#     "rg-3" = {
#       resource_group_name = "rg2rt53"
#       location = "East us"
#       storageaccount = "tge4439er5"
#       blobcontainer = "data7rt"
#       blobfile = "/Users/dhananjay/Downloads/terraform/count.tf"
      
#     }
#   }
  
# }

# resource "azurerm_resource_group" "rg" {
#   for_each = var.resource_group
#   name = each.value.resource_group_name
#   location = each.value.location
# }

# resource "azurerm_storage_account" "st" {

#   for_each = var.resource_group

#   name = each.value.storageaccount
#   resource_group_name = each.value.resource_group_name
#   location = each.value.location
#   account_tier = "Standard"
#   account_replication_type = "LRS"

#   depends_on = [ azurerm_resource_group.rg ]

  
# }

# resource "azurerm_storage_container" "cnt" {
#   for_each = var.resource_group

#   name = each.value.blobcontainer
#   storage_account_name = each.value.storageaccount
#   container_access_type = "blob"
#   depends_on = [ azurerm_storage_account.st ]
  
# }

data "azurerm_resource_group" "rg-1" {
  name = "monadft"
  
}

# resource "azurerm_virtual_network" "vnet" {
#   name = "vnet304"
#   location = data.azurerm_resource_group.rg-1.location
#   resource_group_name = data.azurerm_resource_group.rg-1.name
#   address_space = ["10.3.0.0/16"]

#   subnet  {
#     name = "dub1"
#     address_prefixes = ["10.3.1.0/24"]
#   }

#   depends_on = [ data.azurerm_resource_group.rg-1 ]
  
# }

resource "random_uuid" "vlt" {
  

}

output "ramdom-id" {
  value = random_uuid.vlt.result
}

