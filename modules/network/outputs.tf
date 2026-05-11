# Outputs the VNet name for easy reference.
output "vnet_name" {
  description = "Name of the Virtual Network."
  value       = azurerm_virtual_network.main.name
}

# Outputs the web subnet ID so the compute module can attach the VM NIC to it.
output "web_subnet_id" {
  description = "ID of the web subnet."
  value       = azurerm_subnet.web.id
}

# Outputs all subnet names to show the multi-tier network layout.
output "subnet_names" {
  description = "Names of all created subnets."
  value = {
    web  = azurerm_subnet.web.name
    app  = azurerm_subnet.app.name
    data = azurerm_subnet.data.name
  }
}

# Outputs the NSG ID for reference.
output "network_security_group_id" {
  description = "ID of the Network Security Group."
  value       = azurerm_network_security_group.web.id
}
