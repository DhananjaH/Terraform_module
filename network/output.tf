output "app_subnet_output" {
    value = azurerm_subnet.app-sub
  
}

output "app_subnetid_output" {
  value = azurerm_subnet.app-sub.id
}