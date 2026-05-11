# Creates a short random suffix.
resource "random_string" "storage_suffix" {
  length  = 6
  upper   = false
  special = false
}

# Creates an Azure Storage Account.
resource "azurerm_storage_account" "main" {
  name                     = substr(lower("${var.storage_account_name_prefix}${random_string.storage_suffix.result}"), 0, 24)
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  min_tls_version          = "TLS1_2"

  # Prevents anonymous public access to blobs by default.
  allow_nested_items_to_be_public = false

  tags = var.tags
}
