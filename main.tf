locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
  }
}

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location

  tags = local.common_tags
}

module "network" {
  source = "./modules/network"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  vnet_name                    = var.vnet_name
  vnet_address_space           = var.vnet_address_space
  web_subnet_name              = var.web_subnet_name
  web_subnet_address_prefixes  = var.web_subnet_address_prefixes
  app_subnet_name              = var.app_subnet_name
  app_subnet_address_prefixes  = var.app_subnet_address_prefixes
  data_subnet_name             = var.data_subnet_name
  data_subnet_address_prefixes = var.data_subnet_address_prefixes
  network_security_group_name  = var.network_security_group_name
  allowed_ssh_source_address   = var.allowed_ssh_source_address
  allowed_http_source_address  = var.allowed_http_source_address
  tags                         = local.common_tags
}

module "compute" {
  source = "./modules/compute"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location

  public_ip_name         = var.public_ip_name
  network_interface_name = var.network_interface_name
  linux_vm_name          = var.linux_vm_name
  vm_size                = var.vm_size
  vm_admin_username      = var.vm_admin_username
  ssh_public_key_path    = var.ssh_public_key_path
  subnet_id              = module.network.web_subnet_id
  tags                   = local.common_tags
}

module "storage" {
  source = "./modules/storage"

  resource_group_name         = azurerm_resource_group.main.name
  location                    = azurerm_resource_group.main.location
  storage_account_name_prefix = var.storage_account_name_prefix
  tags                        = local.common_tags
}
