resource "azurerm_role_assignment" "event_grid_function_contributor" {
  scope                = var.dispatcher_function_app_id
  role_definition_name = "Contributor"
  principal_id         = var.event_grid_principal_id
}

resource "azurerm_role_assignment" "dispatcher_storage_contributor" {
  scope                = var.dispatcher_storage_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = var.dispatcher_function_app_principal_id
}

resource "azurerm_role_assignment" "lite_worker_storage_contributor" {
  scope                = var.lite_worker_storage_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = var.lite_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "heavy_worker_storage_contributor" {
  scope                = var.heavy_worker_storage_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = var.heavy_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "claim_check_worker_storage_contributor" {
  scope                = var.claim_check_worker_storage_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = var.claim_check_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "dispatcher_main_storage_reader" {
  scope                = var.dispatcher_storage_id
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = var.dispatcher_function_app_principal_id
}

resource "azurerm_role_assignment" "lite_main_storage_reader" {
  scope                = var.main_storage_id
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = var.lite_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "heavy_main_storage_reader" {
  scope                = var.main_storage_id
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = var.heavy_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "claim_check_main_storage_reader" {
  scope                = var.main_storage_id
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = var.claim_check_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "dispatcher_data_sender" {
  scope                = var.oportunistic_batching_sb_topic_id
  role_definition_name = "Azure Service Bus Data Sender"
  principal_id         = var.dispatcher_function_app_principal_id
}

resource "azurerm_role_assignment" "claim_check_data_sender" {
  scope                = var.claim_check_sb_topic_id
  role_definition_name = "Azure Service Bus Data Sender"
  principal_id         = var.event_grid_principal_id
}

resource "azurerm_role_assignment" "lite_worker_data_receiver" {
  scope                = var.lite_worker_subscription_id
  role_definition_name = "Azure Service Bus Data Receiver"
  principal_id         = var.lite_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "heavy_worker_data_receiver" {
  scope                = var.heavy_worker_subscription_id
  role_definition_name = "Azure Service Bus Data Receiver"
  principal_id         = var.heavy_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "claim_check_worker_data_receiver" {
  scope                = var.claim_check_worker_subscription_id
  role_definition_name = "Azure Service Bus Data Receiver"
  principal_id         = var.claim_check_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "lite_worker_metric_publisher" {
  scope                = var.main_storage_id
  role_definition_name = "Monitoring Metrics Publisher"
  principal_id         = var.lite_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "heavy_worker_metric_publisher" {
  scope                = var.main_storage_id
  role_definition_name = "Monitoring Metrics Publisher"
  principal_id         = var.heavy_worker_function_app_principal_id
}

resource "azurerm_role_assignment" "claim_check_worker_metric_publisher" {
  scope                = var.main_storage_id
  role_definition_name = "Monitoring Metrics Publisher"
  principal_id         = var.claim_check_worker_function_app_principal_id
}
