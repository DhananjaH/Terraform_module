

# resource "azurerm_resource_group" "rg" {
#   name = local.resource_group_name
#   location = local.location
  
# }

# resource "azurerm_network_security_group" "ns1" {
#     name ="testNSG"
#   location = local.location
#   resource_group_name = local.resource_group_name
#   depends_on = [ azurerm_resource_group.rg ]

# }

# resource "azurerm_network_security_rule" "nsrule" {

#   for_each = {for rule in var.security_rule: rule.name => rule}

#   name                        = each.value.name
#   priority                    = each.value.priority
#   direction                   = "Outbound"
#   access                      = "Allow"
#   protocol                    = "Tcp"
#   source_port_range           = "*"
#   destination_port_range      = each.value.destination_port_range
#   source_address_prefix       = "*"
#   destination_address_prefix  = "*"
#   resource_group_name         = local.resource_group_name
#   network_security_group_name = azurerm_network_security_group.ns1.name
  
# }

# output "resource_idlet" {
#   value = azurerm_resource_group.rg
  
# }