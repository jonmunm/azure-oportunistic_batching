output "dispatcher_app_insights_key" {
  value = azurerm_application_insights.dispatcher_app_insights.instrumentation_key
}

output "lite_worker_app_insights_key" {
  value = azurerm_application_insights.lite_worker_app_insights.instrumentation_key
}

output "heavy_worker_app_insights_key" {
  value = azurerm_application_insights.heavy_worker_app_insights.instrumentation_key
}

output "claim_check_worker_app_insights_key" {
  value = azurerm_application_insights.claim_check_worker_app_insights.instrumentation_key
}

output "data_collection_rule_id" {
  value = azurerm_monitor_data_collection_rule.dcr.id
}
