terraform {
  required_version = ">= 1.3.0"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = ">= 3.0.0" }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "2d1b3b56-de97-4189-a8b3-f9a8eaead3d4"
}

module "blob_storage" {
  source = "git@github.com:Karthikn-VR/terraform-azure-blob-storage.git?ref=main"

  # module inputs (from variables.tf of the module)
  resource_group_name     = var.resource_group_name
  create_resource_group   = true
  location                = var.location
  storage_account_name    = var.storage_account_name
  account_tier            = var.account_tier
  replication_type        = var.replication_type
  containers              = var.containers
  container_access_type   = var.container_access_type
  tags                    = var.tags
}
