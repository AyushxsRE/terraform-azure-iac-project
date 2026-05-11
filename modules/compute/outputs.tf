# Outputs the public IP address of the VM.
output "vm_public_ip" {
  description = "Public IP address of the Linux VM."
  value       = azurerm_public_ip.vm.ip_address
}

# Outputs the VM name for reference.
output "linux_vm_name" {
  description = "Name of the Linux VM."
  value       = azurerm_linux_virtual_machine.vm.name
}

# Outputs the network interface ID for reference.
output "network_interface_id" {
  description = "ID of the VM network interface."
  value       = azurerm_network_interface.vm.id
}
