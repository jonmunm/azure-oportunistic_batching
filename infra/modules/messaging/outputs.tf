# output "event_grid_system" {
#   value = azurerm_eventgrid_system_topic.system_topic
# }

output "event_grid_id" {
  value = azurerm_eventgrid_system_topic.event_grid.id
}

output "event_grid_principal_id" {
  value = azurerm_eventgrid_system_topic.event_grid.identity[0].principal_id
}

output "oportunistic_batching_sb_namespace_name" {
  value = azurerm_servicebus_namespace.oportunistic_batching_sb_namespace.name
}

output "claim_check_sb_namespace_name" {
  value = azurerm_servicebus_namespace.claim_check_sb_namespace.name
}

output "oportunistic_batching_sb_topic_name" {
  value = azurerm_servicebus_topic.oportunistic_batching_sb_topic.name
}

output "claim_check_sb_topic_name" {
  value = azurerm_servicebus_topic.claim_check_sb_topic.name
}

output "oportunistic_batching_sb_topic_id" {
  value = azurerm_servicebus_topic.oportunistic_batching_sb_topic.id
}

output "claim_check_sb_topic_id" {
  value = azurerm_servicebus_topic.claim_check_sb_topic.id
}

output "lite_worker_subscription_id" {
  value = azurerm_servicebus_subscription.lite_worker_subscription.id
}

output "lite_worker_subscription_name" {
  value = azurerm_servicebus_subscription.lite_worker_subscription.name
}

output "heavy_worker_subscription_id" {
  value = azurerm_servicebus_subscription.heavy_worker_subscription.id
}

output "heavy_worker_subscription_name" {
  value = azurerm_servicebus_subscription.heavy_worker_subscription.name
}

output "claim_check_worker_subscription_id" {
  value = azurerm_servicebus_subscription.claim_check_worker_subscription.id
}

output "claim_check_worker_subscription_name" {
  value = azurerm_servicebus_subscription.claim_check_worker_subscription.name
}
