# Name of the resource group where networking resources will be created.
variable "resource_group_name" {
  description = "Name of the Azure Resource Group."
  type        = string
}

# Azure region for networking resources.
variable "location" {
  description = "Azure region for the network resources."
  type        = string
}

# Name of the Virtual Network.
variable "vnet_name" {
  description = "Name of the Virtual Network."
  type        = string
}

# Address range for the Virtual Network.
variable "vnet_address_space" {
  description = "Address space for the Virtual Network."
  type        = list(string)
}

# Web subnet name.
variable "web_subnet_name" {
  description = "Name of the web subnet."
  type        = string
}

# Web subnet address range.
variable "web_subnet_address_prefixes" {
  description = "Address prefixes for the web subnet."
  type        = list(string)
}

# Application subnet name.
variable "app_subnet_name" {
  description = "Name of the application subnet."
  type        = string
}

# Application subnet address range.
variable "app_subnet_address_prefixes" {
  description = "Address prefixes for the application subnet."
  type        = list(string)
}

# Data subnet name.
variable "data_subnet_name" {
  description = "Name of the data subnet."
  type        = string
}

# Data subnet address range.
variable "data_subnet_address_prefixes" {
  description = "Address prefixes for the data subnet."
  type        = list(string)
}

# Name of the Network Security Group.
variable "network_security_group_name" {
  description = "Name of the Network Security Group."
  type        = string
}

# Source address range allowed for SSH.
variable "allowed_ssh_source_address" {
  description = "Source IP range allowed for SSH."
  type        = string
}

# Source address range allowed for HTTP.
variable "allowed_http_source_address" {
  description = "Source IP range allowed for HTTP."
  type        = string
}

# Tags passed from the root module.
variable "tags" {
  description = "Tags to apply to supported resources."
  type        = map(string)
}
