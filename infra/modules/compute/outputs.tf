output "dispatcher_function_app" {
  value = azurerm_linux_function_app.dispatcher_app
}

output "dispatcher_function_app_id" {
  value = azurerm_linux_function_app.dispatcher_app.id
}

output "dispatcher_function_app_name" {
  value = azurerm_linux_function_app.dispatcher_app.name
}

output "dispatcher_function_app_principal_id" {
  value = azurerm_linux_function_app.dispatcher_app.identity[0].principal_id
}

output "lite_worker_function_app_id" {
  value = azurerm_linux_function_app.lite_worker_app.id
}

output "lite_worker_function_app_principal_id" {
  value = azurerm_linux_function_app.lite_worker_app.identity[0].principal_id
}

output "heavy_worker_function_app_id" {
  value = azurerm_linux_function_app.heavy_worker_app.id
}

output "heavy_worker_function_app_principal_id" {
  value = azurerm_linux_function_app.heavy_worker_app.identity[0].principal_id
}

output "claim_check_worker_function_app_principal_id" {
  value = azurerm_linux_function_app.claim_check_worker_app.identity[0].principal_id
}
