output "main_storage_id" {
  value = azurerm_storage_account.main_storage.id
}

output "main_storage_uri" {
  value = azurerm_storage_account.main_storage.primary_blob_endpoint
}

output "main_storage_account_name" {
  value = azurerm_storage_account.main_storage.name
}

output "dlq_storage_id" {
  value = azurerm_storage_account.dlq_storage.id
}

output "dlq_storage_container_name" {
  value = azurerm_storage_data_lake_gen2_filesystem.dlq_container.name
}

output "lite_worker_storage_id" {
  value = azurerm_storage_account.lite_function_storage.id
}

output "lite_worker_storage_account_name" {
  value = azurerm_storage_account.lite_function_storage.name
}

output "lite_worker_storage_acoount_primary_key" {
  value = azurerm_storage_account.lite_function_storage.primary_access_key
}

output "heavy_worker_storage_id" {
  value = azurerm_storage_account.heavy_function_storage.id
}

output "heavy_worker_storage_account_name" {
  value = azurerm_storage_account.heavy_function_storage.name
}

output "heavy_worker_storage_acoount_primary_key" {
  value = azurerm_storage_account.heavy_function_storage.primary_access_key
}

output "dispatcher_storage_id" {
  value = azurerm_storage_account.dispatcher_function_storage.id
}

output "dispatcher_storage_account_name" {
  value = azurerm_storage_account.dispatcher_function_storage.name
}

output "dispatcher_storage_acoount_primary_key" {
  value = azurerm_storage_account.dispatcher_function_storage.primary_access_key
}

output "claim_check_storage_id" {
  value = azurerm_storage_account.claim_check_function_storage.id
}

output "claim_check_storage_account_name" {
  value = azurerm_storage_account.claim_check_function_storage.name
}

output "claim_check_storage_account_primary_key" {
  value = azurerm_storage_account.claim_check_function_storage.primary_access_key
}

