resource "azurerm_eventgrid_event_subscription" "dispatcher_function_subscription" {
  count                = var.enable_event_grid_subscription ? 1 : 0
  name                 = "${var.event_grid_subscription_name}-${var.deployment_id}"
  scope                = var.main_storage_id
  included_event_types = ["Microsoft.Storage.BlobCreated"]

  azure_function_endpoint {
    function_id = "${var.dispatcher_function_app_id}/functions/${var.dispatcher_function_name}"
  }

  storage_blob_dead_letter_destination {
    storage_account_id          = var.dlq_storage_id
    storage_blob_container_name = var.dlq_storage_container_name
  }

  dead_letter_identity {
    type = "SystemAssigned"
  }
}
