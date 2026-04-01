resource "azurerm_service_plan" "dispatcher_plan" {
  name                = "${var.dispatcher_plan_name}-${var.deployment_id}"
  resource_group_name = var.rg_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = "Y1"
}

resource "azurerm_linux_function_app" "dispatcher_app" {
  name                = "${var.dispatcher_app_name}-${var.deployment_id}"
  resource_group_name = var.rg_name
  location            = var.location

  service_plan_id            = azurerm_service_plan.dispatcher_plan.id
  storage_account_name       = var.dispatcher_storage_account_name
  storage_account_access_key = var.dispatcher_storage_account_primary_key

  site_config {
    application_stack { python_version = "3.11" }
  }

  identity { type = "SystemAssigned" }

  app_settings = {
    "APPINSIGHTS_INSTRUMENTATIONKEY"                = var.dispatcher_app_insights_key
    "ServiceBusConnection__fullyQualifiedNamespace" = "${var.oportunistic_batching_sb_namespace_name}.servicebus.windows.net"
    "SERVICE_BUS_TOPIC_NAME"                        = var.oportunistic_batching_sb_topic_name
    "AzureWebJobsStorage__accountName"              = var.dispatcher_storage_account_name
    "AzureWebJobsStorage__credential"               = "managedidentity"
    "AZURE_MONITOR_METRICS_URL"                     = "https://eastus.monitoring.azure.com${var.main_storage_id}/metrics"
  }
}

resource "azurerm_service_plan" "lite_worker_plan" {
  name                = "${var.lite_worker_plan_name}-${var.deployment_id}"
  resource_group_name = var.rg_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = "Y1"
}

resource "azurerm_linux_function_app" "lite_worker_app" {
  name                = "${var.lite_worker_app_name}-${var.deployment_id}"
  resource_group_name = var.rg_name
  location            = var.location

  service_plan_id            = azurerm_service_plan.lite_worker_plan.id
  storage_account_name       = var.lite_worker_storage_account_name
  storage_account_access_key = var.lite_worker_storage_account_primary_key

  site_config {
    application_stack { python_version = "3.11" }
  }

  identity { type = "SystemAssigned" }

  app_settings = {
    "APPINSIGHTS_INSTRUMENTATIONKEY"                = var.lite_worker_app_insights_key
    "ServiceBusConnection__fullyQualifiedNamespace" = "${var.oportunistic_batching_sb_namespace_name}.servicebus.windows.net"
    "SERVICE_BUS_TOPIC_NAME"                        = var.oportunistic_batching_sb_topic_name
    "SERVICE_BUS_SUBSCRIPTION_NAME"                 = var.lite_worker_subscription_name
    "AzureWebJobsStorage__accountName"              = var.lite_worker_storage_account_name
    "AzureWebJobsStorage__credential"               = "managedidentity"
    "AZURE_MONITOR_METRICS_URL"                     = "https://eastus.monitoring.azure.com${var.main_storage_id}/metrics"
    "WORKER_NAME"                                   = "Lite"
  }
}

resource "azurerm_service_plan" "heavy_worker_plan" {
  name                = "${var.heavy_worker_plan_name}-${var.deployment_id}"
  resource_group_name = var.rg_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = "EP1"
}

resource "azurerm_linux_function_app" "heavy_worker_app" {
  name                = "${var.heavy_worker_app_name}-${var.deployment_id}"
  resource_group_name = var.rg_name
  location            = var.location

  service_plan_id            = azurerm_service_plan.heavy_worker_plan.id
  storage_account_name       = var.heavy_worker_storage_account_name
  storage_account_access_key = var.heavy_worker_storage_account_primary_key

  site_config {
    application_stack { python_version = "3.11" }
  }

  identity { type = "SystemAssigned" }

  app_settings = {
    "APPINSIGHTS_INSTRUMENTATIONKEY"                = var.heavy_worker_app_insights_key
    "ServiceBusConnection__fullyQualifiedNamespace" = "${var.oportunistic_batching_sb_namespace_name}.servicebus.windows.net"
    "SERVICE_BUS_TOPIC_NAME"                        = var.oportunistic_batching_sb_topic_name
    "SERVICE_BUS_SUBSCRIPTION_NAME"                 = var.heavy_worker_subscription_name
    "AzureWebJobsStorage__accountName"              = var.heavy_worker_storage_account_name
    "AzureWebJobsStorage__credential"               = "managedidentity"
    "AZURE_MONITOR_METRICS_URL"                     = "https://eastus.monitoring.azure.com${var.main_storage_id}/metrics"
    "WORKER_NAME"                                   = "Heavy"
  }
}

resource "azurerm_service_plan" "claim_check_worker_plan" {
  name                = "${var.claim_check_worker_plan_name}-${var.deployment_id}"
  resource_group_name = var.rg_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = "EP1"
}

resource "azurerm_linux_function_app" "claim_check_worker_app" {
  name                = "${var.claim_check_worker_app_name}-${var.deployment_id}"
  resource_group_name = var.rg_name
  location            = var.location

  service_plan_id            = azurerm_service_plan.heavy_worker_plan.id
  storage_account_name       = var.claim_check_worker_storage_account_name
  storage_account_access_key = var.claim_check_worker_storage_account_primary_key

  site_config {
    application_stack { python_version = "3.11" }
  }

  identity { type = "SystemAssigned" }

  app_settings = {
    "APPINSIGHTS_INSTRUMENTATIONKEY"                = var.claim_check_worker_app_insights_key
    "ServiceBusConnection__fullyQualifiedNamespace" = "${var.claim_check_sb_namespace_name}.servicebus.windows.net"
    "SERVICE_BUS_TOPIC_NAME"                        = var.claim_check_sb_topic_name
    "SERVICE_BUS_SUBSCRIPTION_NAME"                 = var.claim_check_worker_subscription_name
    "AzureWebJobsStorage__accountName"              = var.claim_check_worker_storage_account_name
    "AzureWebJobsStorage__credential"               = "managedidentity"
    "AZURE_MONITOR_METRICS_URL"                     = "https://eastus.monitoring.azure.com${var.main_storage_id}/metrics"
    "WORKER_NAME"                                   = "Claim Check"
  }
}
