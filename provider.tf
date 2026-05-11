# This block tells Terraform which providers and versions this project needs.
# The azurerm provider is used to create resources in Microsoft Azure.
# The random provider is used only to create a unique storage account suffix.
terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

# The AzureRM provider uses Azure CLI authentication by default.
# Before running Terraform, login using:
# az login
provider "azurerm" {
  features {}
}
