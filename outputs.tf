# Displays the name of the created resource group.
output "resource_group_name" {
  description = "Name of the Azure Resource Group."
  value       = azurerm_resource_group.main.name
}

# Displays the public IP address of the Linux VM.
# Use this IP address to SSH into the VM after deployment.
output "vm_public_ip" {
  description = "Public IP address of the Linux VM."
  value       = module.compute.vm_public_ip
}

# Displays the generated Azure storage account name.
output "storage_account_name" {
  description = "Name of the Azure Storage Account."
  value       = module.storage.storage_account_name
}

# Displays the Virtual Network name.
output "virtual_network_name" {
  description = "Name of the Azure Virtual Network."
  value       = module.network.vnet_name
}

# Displays the subnet names created for the multi-tier network.
output "subnet_names" {
  description = "Names of the web, app, and data subnets."
  value       = module.network.subnet_names
}
