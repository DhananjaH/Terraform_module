
terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.35.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  subscription_id = "007b6c5d-f78b-4f1e-9e29-62e35491b0e9"
  client_id       = "28306c82-3fe0-49b3-acce-54fc19d9ad75"
  client_secret   = "VGU8Q~UGkTZswIJvmKueedB.BDQhsp.adapb9dbg"
  tenant_id       = "d906250c-b1ba-49ce-8ff5-f8a8cd61723d"
  features {}
}

# locals{

#   resource_group_name ="Vmtest"
#   location = "central India"
# }

# resource "azurerm_resource_group" "rsg1" {
#   name = local.resource_group_name
#   location = local.location
  
# }

#---------------VM ----------------


# resource "azurerm_virtual_network" "vnet1" {
#   name                = "testvnet"
#   address_space       = ["10.1.0.0/16"]
#   location            = azurerm_resource_group.rsg1.location
#   resource_group_name = azurerm_resource_group.rsg1.name
# }
# resource "azurerm_subnet" "sub1" {
#   name                 = "internal"
#   resource_group_name  = azurerm_resource_group.rsg1.name
#   virtual_network_name = azurerm_virtual_network.vnet1.name
#   address_prefixes     = ["10.1.2.0/24"]
# }

# resource "azurerm_network_interface" "example" {
#   name                = "nic1"
#   location            = azurerm_resource_group.rsg1.location
#   resource_group_name = azurerm_resource_group.rsg1.name

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = azurerm_subnet.sub1.id
#     private_ip_address_allocation = "Dynamic"
#   }
# }

# resource "azurerm_windows_virtual_machine" "example" {
#   name                = "example-machine"
#   resource_group_name = azurerm_resource_group.rsg1.name
#   location            = azurerm_resource_group.rsg1.location
#   size                = "Standard_F2"
#   admin_username      = "adminuser"
#   admin_password      = "P@$$w0rd1234!"
#   network_interface_ids = [
#     azurerm_network_interface.example.id,
#   ]

#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = "MicrosoftWindowsServer"
#     offer     = "WindowsServer"
#     sku       = "2016-Datacenter"
#     version   = "latest"
#   }
# }


#--------------Vm end ----------------





# locals {
#   resource_group_name ="myrs"
#   location = "Central India"
# }
# locals {
#   resource_group_name = "Terraform-Dh"
#   location= "North Europe"
#   virtual_network ={
#     name = "vnet-1"
#     address_space = "10.0.0.0/20"

#   }
#   subnet = [
#     {
#     name = "subnet1"
#     address_prefix = ["10.0.1.0/24"]
#     },
#     {
#       name = "subent2"
#       address_prefix = ["10.0.2.0/24"]
#     }
#   ]

# }


# resource "azurerm_resource_group" "app_gep"{
#   name= local.resource_group_name
#   location= local.location
# }

///// Azure Virtual Netowrk  ////

# resource "azurerm_virtual_network" "vnet" {
#   name                = local.virtual_network.name
#   location            = local.location
#   resource_group_name = local.resource_group_name
#   address_space       = [local.virtual_network.address_space]
  
# depends_on = [ azurerm_resource_group.app_gep ]

# }

# resource "azurerm_subnet" "sub" {
#   name = local.subnet[0].name
#   resource_group_name = local.resource_group_name
#   virtual_network_name = local.virtual_network.name
#   address_prefixes = local.subnet[0].address_prefix
#   depends_on = [ azurerm_virtual_network.vnet ]
  
  
# }
# resource "azurerm_subnet" "sub2" {
#   name = local.subnet[1].name
#   resource_group_name = local.resource_group_name
#   virtual_network_name = local.virtual_network.name
#   address_prefixes = local.subnet[1].address_prefix
#   depends_on = [ azurerm_virtual_network.vnet ]
  
# }


/// End Azure Virtual Network////



//// Azure Storage account ///////

# resource "azurerm_storage_account" "storage_account" {
#   name                     = "terrstorage34"
#   resource_group_name      = "Terraform-Dh"
#   location                 = "North Europe"
#   account_tier             = "Standard"
#   account_replication_type = "LRS"


#   depends_on = [ azurerm_resource_group.app_gep ]
# }

# resource "azurerm_storage_container" "cont1" {
#   name                  = "data"
#   storage_account_name  = "terrstorage34"
#   container_access_type = "container"
#   depends_on = [ azurerm_storage_account.storage_account ]
# }

# # This is used to upload a local file onto the container
# resource "azurerm_storage_blob" "sample" {
#   name                   = "main.txt"
#   storage_account_name   = "terrstorage34"
#   storage_container_name = "data"
#   type                   = "Block"
#   source                 = "main.tf"
#   depends_on = [ azurerm_storage_container.cont1 ]
# }


//// End Azure Storage Account ////////























# data "azurerm_resources" "values" {
#   resource_group_name = "ns_Dh"
# }

# output "resources" {
#   value = data.azurerm_resources.values.resources
# }

# data azurerm_subnet "dsub" {
#   name = "dsub"
#   virtual_network_name = "D_vnet1"
#   resource_group_name =  local.resource_group_name
# }
# resource "azurerm_virtual_network" "Vnet" {
#   name = "D_vnet1"
#   location = local.location
#   resource_group_name = local.resource_group_name
#   address_space = ["10.0.0.0/16"]

#   subnet  {
#     name = "dsub"
#     address_prefix = "10.0.1.0/24"

#   }


#   depends_on = [ azurerm_resource_group.app_grp ]
  
# }

# resource "azurerm_network_interface" "app_interface" {
#   name                = "app-interface"
#   location            = local.location
#   resource_group_name = local.resource_group_name

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = data.azurerm_subnet.dsub.id
#     private_ip_address_allocation = "Dynamic"
#   }

#   depends_on = [
#     azurerm_virtual_network.Vnet
#   ]
# }

# resource "azurerm_windows_virtual_machine" "app_vm" {
#   name                = "appvm"
#   resource_group_name = local.resource_group_name
#   location            = local.location
#   size                = "Standard_D2s_v3"
#   admin_username      = "demousr"
#   admin_password      = "Azure@123"
  # network_interface_ids = [
  #   azurerm_network_interface.app_interface.id,
  # ]

  # os_disk {
  #   caching              = "ReadWrite"
  #   storage_account_type = "Standard_LRS"
  # }

  # source_image_reference {
  #   publisher = "MicrosoftWindowsServer"
  #   offer     = "WindowsServer"
  #   sku       = "2019-Datacenter"
  #   version   = "latest"
  # }

  # depends_on = [
  #   azurerm_network_interface.app_interface
  # ]
# }


# new deployment 

# locals {
#   resource_group="app-grp"
#   location="North Europe"
# }

# data "azurerm_subnet" "SubnetA" {
#   name                 = "SubnetA"
#   virtual_network_name = "app-network"
#   resource_group_name  = local.resource_group
# }

# resource "azurerm_resource_group" "app_grp"{
#   name=local.resource_group
#   location=local.location
# }

# resource "azurerm_virtual_network" "app_network" {
#   name                = "app-network"
#   location            = local.location
#   resource_group_name = azurerm_resource_group.app_grp.name
#   address_space       = ["10.0.0.0/16"]

#   subnet {
#     name           = "SubnetA"
#     address_prefix = "10.0.1.0/24"
#   }  
# }

# resource "azurerm_network_interface" "app_interface" {
#   name                = "app-interface"
#   location            = local.location
#   resource_group_name = local.resource_group

#   ip_configuration {
#     name                          = "internal"
#     subnet_id                     = data.azurerm_subnet.SubnetA.id
#     private_ip_address_allocation = "Dynamic"
#   }

#   depends_on = [
#     azurerm_virtual_network.app_network
#   ]
# }

# resource "azurerm_windows_virtual_machine" "app_vm" {
#   name                = "appvm"
#   resource_group_name = local.resource_group
#   location            = local.location
#   size                = "Standard_D2s_v3"
#   admin_username      = "demousr"
#   admin_password      = "Azure@123"
#   network_interface_ids = [
#     azurerm_network_interface.app_interface.id,
#   ]

#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = "MicrosoftWindowsServer"
#     offer     = "WindowsServer"
#     sku       = "2019-Datacenter"
#     version   = "latest"
#   }

#   depends_on = [
#     azurerm_network_interface.app_interface
#   ]
# }