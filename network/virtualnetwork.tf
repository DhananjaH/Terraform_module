
resource "azurerm_virtual_network" "vnet-1" {
  name = var.vnet_name
  location = var.location
  resource_group_name = var.resourcegroup_name
  address_space = ["10.0.0.0/16"]
  
  depends_on = [ var.resourcegroup_name ]
  
}

resource "azurerm_subnet" "app-sub" {
  name = var.app-subnet
  resource_group_name = var.resourcegroup_name
  virtual_network_name = var.vnet_name
  address_prefixes = ["10.0.1.0/24"]

depends_on = [ azurerm_virtual_network.vnet-1 ]
  
}

resource "azurerm_subnet" "db-sub" {
  name = var.data-subnet
  resource_group_name = var.resourcegroup_name
  virtual_network_name = var.vnet_name
  address_prefixes = ["10.0.2.0/24"]

  depends_on = [ azurerm_virtual_network.vnet-1 ]
  
}