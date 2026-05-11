# Name of the resource group where compute resources will be created.
variable "resource_group_name" {
  description = "Name of the Azure Resource Group."
  type        = string
}

# Azure region for compute resources.
variable "location" {
  description = "Azure region for compute resources."
  type        = string
}

# Name of the public IP resource.
variable "public_ip_name" {
  description = "Name of the public IP address."
  type        = string
}

# Name of the network interface.
variable "network_interface_name" {
  description = "Name of the network interface."
  type        = string
}

# Name of the Linux virtual machine.
variable "linux_vm_name" {
  description = "Name of the Linux VM."
  type        = string
}

# VM size, such as Standard_B1s.
variable "vm_size" {
  description = "Azure VM size."
  type        = string
}

# Admin username used for SSH login.
variable "vm_admin_username" {
  description = "Admin username for the Linux VM."
  type        = string
}

# Local path to the SSH public key.
variable "ssh_public_key_path" {
  description = "Path to the SSH public key."
  type        = string
}

# Web subnet ID from the network module.
variable "subnet_id" {
  description = "Subnet ID where the VM NIC will be deployed."
  type        = string
}

# Tags passed from the root module.
variable "tags" {
  description = "Tags to apply to supported resources."
  type        = map(string)
}
