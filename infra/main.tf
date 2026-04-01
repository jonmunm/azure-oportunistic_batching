resource "azurerm_resource_group" "rg" {
  name     = "${var.rg_name}-${var.deployment_id}"
  location = var.region
}

module "storage" {
  source                                  = "./modules/storage"
  location                                = var.region
  rg_name                                 = azurerm_resource_group.rg.name
  deployment_id                           = var.deployment_id
  main_storage_account_name               = var.main_storage_account_name
  main_storage_uami_name                  = var.main_storage_uami_name
  main_storage_container_name             = var.main_storage_container_name
  dlq_storage_account_name                = var.dlq_storage_account_name
  dlq_storage_container_name              = var.dlq_storage_container_name
  dispatcher_storage_account_name         = var.dispatcher_storage_account_name
  lite_worker_storage_account_name        = var.lite_worker_storage_account_name
  heavy_worker_storage_account_name       = var.heavy_worker_storage_account_name
  claim_check_worker_storage_account_name = var.claim_check_worker_storage_account_name
}

module "messaging" {
  source                                   = "./modules/messaging"
  location                                 = azurerm_resource_group.rg.location
  rg_name                                  = azurerm_resource_group.rg.name
  deployment_id                            = var.deployment_id
  oportunistic_batching_sb_namespace_name  = var.oportunistic_batching_sb_namespace_name
  oportunistic_batching_sb_topic_name      = var.oportunistic_batching_sb_topic_name
  event_grid_name                          = var.event_grid_name
  event_grid_topic_name                    = var.event_grid_topic_name
  claim_check_event_grid_subscription_name = var.claim_check_event_grid_subscription_name
  lite_worker_subscription_name            = var.lite_worker_subscription_name
  heavy_worker_subscription_name           = var.heavy_worker_subscription_name
  claim_check_worker_subscription_name     = var.claim_check_worker_subscription_name
  main_storage_id                          = module.storage.main_storage_id
  dlq_storage_id                           = module.storage.dlq_storage_id
  dlq_storage_container_name               = module.storage.dlq_storage_container_name
  file_size_threshold                      = var.file_size_threshold
  claim_check_sb_namespace_name            = var.claim_check_sb_namespace_name
  claim_check_sb_topic_name                = var.claim_check_sb_topic_name
}

module "monitoring" {
  source                               = "./modules/monitoring"
  location                             = var.region
  rg_name                              = azurerm_resource_group.rg.name
  rg_id                                = azurerm_resource_group.rg.id
  deployment_id                        = var.deployment_id
  main_storage_account_id              = module.storage.main_storage_id
  la_namespace_name                    = var.la_namespace_name
  custom_log_table_name                = var.custom_log_table_name
  data_collection_endpoint_name        = var.data_collection_endpoint_name
  data_collection_rule_name            = var.data_collection_rule_name
  dispatcher_app_insights_name         = var.dispatcher_app_insights_name
  dispatcher_function_name             = var.dispatcher_function_name
  lite_worker_app_insights_name        = var.lite_worker_app_insights_name
  lite_worker_function_name            = var.lite_worker_function_name
  heavy_worker_app_insights_name       = var.heavy_worker_app_insights_name
  heavy_worker_function_name           = var.heavy_worker_function_name
  claim_check_worker_app_insights_name = var.claim_check_worker_app_insights_name
  claim_check_worker_function_name     = var.claim_check_worker_function_name
}

module "compute" {
  source                                         = "./modules/compute"
  location                                       = azurerm_resource_group.rg.location
  rg_name                                        = azurerm_resource_group.rg.name
  deployment_id                                  = var.deployment_id
  main_storage_id                                = module.storage.main_storage_id
  oportunistic_batching_sb_namespace_name        = module.messaging.oportunistic_batching_sb_namespace_name
  oportunistic_batching_sb_topic_name            = module.messaging.oportunistic_batching_sb_topic_name
  lite_worker_subscription_name                  = module.messaging.lite_worker_subscription_name
  heavy_worker_subscription_name                 = module.messaging.heavy_worker_subscription_name
  claim_check_worker_subscription_name           = module.messaging.claim_check_worker_subscription_name
  dispatcher_app_name                            = var.dispatcher_app_name
  dispatcher_plan_name                           = var.dispatcher_plan_name
  dispatcher_app_insights_key                    = module.monitoring.dispatcher_app_insights_key
  dispatcher_storage_account_name                = module.storage.dispatcher_storage_account_name
  dispatcher_storage_account_primary_key         = module.storage.dispatcher_storage_acoount_primary_key
  lite_worker_app_name                           = var.lite_worker_app_name
  lite_worker_plan_name                          = var.lite_worker_plan_name
  lite_worker_app_insights_key                   = module.monitoring.lite_worker_app_insights_key
  lite_worker_storage_account_name               = module.storage.lite_worker_storage_account_name
  lite_worker_storage_account_primary_key        = module.storage.lite_worker_storage_acoount_primary_key
  heavy_worker_app_name                          = var.heavy_worker_app_name
  heavy_worker_plan_name                         = var.heavy_worker_plan_name
  heavy_worker_app_insights_key                  = module.monitoring.heavy_worker_app_insights_key
  heavy_worker_storage_account_name              = module.storage.heavy_worker_storage_account_name
  heavy_worker_storage_account_primary_key       = module.storage.heavy_worker_storage_acoount_primary_key
  claim_check_sb_namespace_name                  = module.messaging.claim_check_sb_namespace_name
  claim_check_sb_topic_name                      = module.messaging.claim_check_sb_topic_name
  claim_check_subscription_name                  = module.messaging.claim_check_worker_subscription_name
  claim_check_worker_plan_name                   = var.claim_check_worker_plan_name
  claim_check_worker_app_name                    = var.claim_check_worker_app_name
  claim_check_worker_app_insights_key            = module.monitoring.claim_check_worker_app_insights_key
  claim_check_worker_storage_account_name        = module.storage.claim_check_storage_account_name
  claim_check_worker_storage_account_primary_key = module.storage.claim_check_storage_account_primary_key

}

module "other_resources" {
  source                         = "./modules/other_resources"
  deployment_id                  = var.deployment_id
  event_grid_subscription_name   = var.oportunistic_batching_event_grid_subscription_name
  dispatcher_function_app_id     = module.compute.dispatcher_function_app_id
  dispatcher_function_name       = var.dispatcher_function_name
  dlq_storage_id                 = module.storage.dlq_storage_id
  dlq_storage_container_name     = var.dlq_storage_container_name
  enable_event_grid_subscription = var.enable_event_grid_subscription
  main_storage_id                = module.storage.main_storage_id
}

module "iam" {
  source                                       = "./modules/iam"
  location                                     = azurerm_resource_group.rg.location
  rg_name                                      = azurerm_resource_group.rg.name
  event_grid_principal_id                      = module.messaging.event_grid_principal_id
  dlq_storage_id                               = module.storage.dlq_storage_id
  main_storage_id                              = module.storage.main_storage_id
  oportunistic_batching_sb_topic_id            = module.messaging.oportunistic_batching_sb_topic_id
  claim_check_sb_topic_id                      = module.messaging.claim_check_sb_topic_id
  lite_worker_subscription_id                  = module.messaging.lite_worker_subscription_id
  heavy_worker_subscription_id                 = module.messaging.heavy_worker_subscription_id
  claim_check_worker_subscription_id           = module.messaging.claim_check_worker_subscription_id
  dispatcher_storage_id                        = module.storage.dispatcher_storage_id
  lite_worker_storage_id                       = module.storage.lite_worker_storage_id
  heavy_worker_storage_id                      = module.storage.heavy_worker_storage_id
  dispatcher_function_app_principal_id         = module.compute.dispatcher_function_app_principal_id
  lite_worker_function_app_principal_id        = module.compute.lite_worker_function_app_principal_id
  heavy_worker_function_app_principal_id       = module.compute.heavy_worker_function_app_principal_id
  claim_check_worker_function_app_principal_id = module.compute.claim_check_worker_function_app_principal_id
  claim_check_worker_storage_id                = module.storage.claim_check_storage_id
  dispatcher_function_app_id                   = module.compute.dispatcher_function_app_id
  lite_worker_function_app_id                  = module.compute.lite_worker_function_app_id
  heavy_worker_function_app_id                 = module.compute.heavy_worker_function_app_id
}


