# outputs.tf for use-blob-storage project

# Output the storage account name
output "storage_account_name" {
  description = "The name of the Azure Storage Account"
  value       = module.blob_storage.storage_account_name
}

# Output the list of blob container names
output "containers" {
  description = "List of blob containers created in the storage account"
  value       = module.blob_storage.container_names  # must match the module output
}
