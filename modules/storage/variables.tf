# Name of the resource group where the storage account will be created.
variable "resource_group_name" {
  description = "Name of the Azure Resource Group."
  type        = string
}

# Azure region for the storage account.
variable "location" {
  description = "Azure region for the storage account."
  type        = string
}

# Prefix for the storage account name.
variable "storage_account_name_prefix" {
  description = "Lowercase storage account name prefix."
  type        = string
}

# Tags passed from the root module.
variable "tags" {
  description = "Tags to apply to supported resources."
  type        = map(string)
}
