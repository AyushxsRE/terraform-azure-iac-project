# Name of the Azure Resource Group that will contain all project resources.
variable "resource_group_name" {
  description = "Name of the Azure Resource Group."
  type        = string
  default     = "rg-terraform-azure-iac-dev"
}

# Azure region where resources will be deployed.
variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "West US"
}

# Project name used in resource tags.
variable "project_name" {
  description = "Project name used for tagging resources."
  type        = string
  default     = "terraform-azure-iac-project"
}

# Environment name used in resource tags and naming.
variable "environment" {
  description = "Environment name, such as dev, test, or prod."
  type        = string
  default     = "dev"
}

# Owner name used in resource tags.
variable "owner" {
  description = "Owner of the resources."
  type        = string
  default     = "college-fresher"
}

# Name of the Virtual Network.
variable "vnet_name" {
  description = "Name of the Azure Virtual Network."
  type        = string
  default     = "vnet-multitier-dev"
}

# IP address range for the Virtual Network.
variable "vnet_address_space" {
  description = "Address space for the Virtual Network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

# Web subnet name.
variable "web_subnet_name" {
  description = "Name of the web tier subnet."
  type        = string
  default     = "snet-web-dev"
}

# Web subnet IP range.
variable "web_subnet_address_prefixes" {
  description = "Address prefixes for the web tier subnet."
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

# App subnet name.
variable "app_subnet_name" {
  description = "Name of the application tier subnet."
  type        = string
  default     = "snet-app-dev"
}

# App subnet IP range.
variable "app_subnet_address_prefixes" {
  description = "Address prefixes for the application tier subnet."
  type        = list(string)
  default     = ["10.0.2.0/24"]
}

# Data subnet name.
variable "data_subnet_name" {
  description = "Name of the data tier subnet."
  type        = string
  default     = "snet-data-dev"
}

# Data subnet IP range.
variable "data_subnet_address_prefixes" {
  description = "Address prefixes for the data tier subnet."
  type        = list(string)
  default     = ["10.0.3.0/24"]
}

# Name of the Network Security Group.
variable "network_security_group_name" {
  description = "Name of the Network Security Group."
  type        = string
  default     = "nsg-web-dev"
}

# Source address allowed to connect over SSH.
# For learning, 0.0.0.0/0 is simple. For better security, replace it with your public IP.
variable "allowed_ssh_source_address" {
  description = "Source IP range allowed for SSH access."
  type        = string
  default     = "0.0.0.0/0"
}

# Source address allowed to connect over HTTP.
variable "allowed_http_source_address" {
  description = "Source IP range allowed for HTTP access."
  type        = string
  default     = "0.0.0.0/0"
}

# Name of the Azure Public IP resource.
variable "public_ip_name" {
  description = "Name of the public IP address resource."
  type        = string
  default     = "pip-linuxvm-dev"
}

# Name of the Network Interface connected to the VM.
variable "network_interface_name" {
  description = "Name of the VM network interface."
  type        = string
  default     = "nic-linuxvm-dev"
}

# Name of the Ubuntu Linux Virtual Machine.
variable "linux_vm_name" {
  description = "Name of the Linux virtual machine."
  type        = string
  default     = "vm-linux-web-dev"
}

# Small standard VM size for this learning project.
# Standard_D2s_v3 is used because it is available in West US for this subscription.
variable "vm_size" {
  description = "Azure VM size."
  type        = string
  default     = "Standard_D2s_v3"
}

# Admin username used to SSH into the VM.
variable "vm_admin_username" {
  description = "Admin username for the Linux VM."
  type        = string
  default     = "azureuser"
}

# Path to your SSH public key.
# The private key should never be committed to GitHub.
variable "ssh_public_key_path" {
  description = "Local path to the SSH public key used for VM login."
  type        = string
  default     = "~/.ssh/azure_iac_key.pub"
}

# Storage account name prefix.
# The storage module adds a random suffix because names must be globally unique.
variable "storage_account_name_prefix" {
  description = "Lowercase prefix for the Azure storage account name."
  type        = string
  default     = "iacstorage"
}
