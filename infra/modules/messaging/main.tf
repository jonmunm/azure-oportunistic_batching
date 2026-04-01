resource "azurerm_servicebus_namespace" "oportunistic_batching_sb_namespace" {
  name                = "${var.oportunistic_batching_sb_namespace_name}-${var.deployment_id}"
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = "Standard"
}

resource "azurerm_servicebus_namespace" "claim_check_sb_namespace" {
  name                = "${var.claim_check_sb_namespace_name}-${var.deployment_id}"
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = "Standard"
}

resource "azurerm_servicebus_topic" "oportunistic_batching_sb_topic" {
  name         = "${var.oportunistic_batching_sb_topic_name}-${var.deployment_id}"
  namespace_id = azurerm_servicebus_namespace.oportunistic_batching_sb_namespace.id
}

resource "azurerm_servicebus_topic" "claim_check_sb_topic" {
  name         = "${var.claim_check_sb_topic_name}-${var.deployment_id}"
  namespace_id = azurerm_servicebus_namespace.claim_check_sb_namespace.id
}

resource "azurerm_servicebus_subscription" "lite_worker_subscription" {
  name               = "${var.lite_worker_subscription_name}-${var.deployment_id}"
  topic_id           = azurerm_servicebus_topic.oportunistic_batching_sb_topic.id
  max_delivery_count = 10
  requires_session   = false
}

resource "azurerm_servicebus_subscription" "heavy_worker_subscription" {
  name               = "${var.heavy_worker_subscription_name}-${var.deployment_id}"
  topic_id           = azurerm_servicebus_topic.oportunistic_batching_sb_topic.id
  max_delivery_count = 10
  requires_session   = false
}

resource "azurerm_servicebus_subscription" "claim_check_worker_subscription" {
  name               = "${var.claim_check_worker_subscription_name}-${var.deployment_id}"
  topic_id           = azurerm_servicebus_topic.claim_check_sb_topic.id
  max_delivery_count = 10
  requires_session   = false
}

resource "azurerm_servicebus_subscription_rule" "heavy_worker_subscription_rule" {
  name            = "heavyWorkerRule"
  subscription_id = azurerm_servicebus_subscription.heavy_worker_subscription.id
  filter_type     = "SqlFilter"
  sql_filter      = "FileSize >= ${var.file_size_threshold}"
}

resource "azurerm_servicebus_subscription_rule" "lite_worker_subscription_rule" {
  name            = "liteWorkerRule"
  subscription_id = azurerm_servicebus_subscription.lite_worker_subscription.id
  filter_type     = "SqlFilter"
  sql_filter      = "FileSize < ${var.file_size_threshold}"
}

resource "azurerm_eventgrid_system_topic" "event_grid" {
  name                = "${var.event_grid_name}-${var.deployment_id}"
  resource_group_name = var.rg_name
  location            = var.location
  source_resource_id  = var.main_storage_id
  topic_type          = "Microsoft.Storage.StorageAccounts"

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_role_assignment" "event_grid_storage_contributor" {
  scope                = var.dlq_storage_id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_eventgrid_system_topic.event_grid.identity[0].principal_id
}

resource "time_sleep" "wait_for_rbac" {
  depends_on      = [azurerm_role_assignment.event_grid_storage_contributor]
  create_duration = "60s"
}

resource "azurerm_eventgrid_system_topic_event_subscription" "claim_check_subscription" {
  name                          = "${var.claim_check_event_grid_subscription_name}-${var.deployment_id}"
  system_topic                  = azurerm_eventgrid_system_topic.event_grid.name
  resource_group_name           = var.rg_name
  service_bus_topic_endpoint_id = azurerm_servicebus_topic.claim_check_sb_topic.id
  included_event_types          = ["Microsoft.Storage.BlobCreated"]

  storage_blob_dead_letter_destination {
    storage_account_id          = var.dlq_storage_id
    storage_blob_container_name = var.dlq_storage_container_name
  }

  delivery_identity {
    type = "SystemAssigned"
  }

  depends_on = [time_sleep.wait_for_rbac]
}
