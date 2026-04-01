# General
rg_name             = "rg-oportunistic-batching"
region              = "eastus"
file_size_threshold = 3760000

# Storage
main_storage_account_name               = "stoportbatching"
main_storage_container_name             = "raw-data"
main_storage_uami_name                  = "stoportunisticbatching-uami"
dlq_storage_account_name                = "stdlq"
dlq_storage_container_name              = "failed-messages"
dispatcher_storage_account_name         = "stfuncdispatcher"
lite_worker_storage_account_name        = "stfuncliteworker"
heavy_worker_storage_account_name       = "stfuncheavyworker"
claim_check_worker_storage_account_name = "stfunccckworker"

# Monitoring
la_namespace_name                    = "log-ws"
custom_log_table_name                = "EventsLogs_CL"
data_collection_endpoint_name        = "python-cli-logs-endpoint"
data_collection_rule_name            = "python-cli-logs-rule"
dispatcher_app_insights_name         = "app-insights-dispatcher"
lite_worker_app_insights_name        = "app-insights-lite-worker"
heavy_worker_app_insights_name       = "app-insights-heavy-worker"
claim_check_worker_app_insights_name = "app-insights-claim-check-worker"

# Messaging
oportunistic_batching_sb_namespace_name            = "sb-oportunistic-batching"
oportunistic_batching_sb_topic_name                = "messages"
lite_worker_subscription_name                      = "lite-worker-subscription"
heavy_worker_subscription_name                     = "heavy-worker-subscription"
claim_check_worker_subscription_name               = "claim-check-worker-subscription"
event_grid_name                                    = "eg-oportunistic-batching"
event_grid_topic_name                              = "blobs-created"
oportunistic_batching_event_grid_subscription_name = "oportunistic-batching-subscription"
claim_check_event_grid_subscription_name           = "claim-check-subscription"
claim_check_sb_namespace_name                      = "sb-claim-check"
claim_check_sb_topic_name                          = "messages"

# Compute
dispatcher_plan_name             = "asp-dispatcher"
dispatcher_app_name              = "func-dispatcher"
dispatcher_function_name         = "dispatcher"
lite_worker_plan_name            = "asp-lite-worker"
lite_worker_app_name             = "func-lite-worker"
lite_worker_function_name        = "lite_worker"
heavy_worker_plan_name           = "asp-heavy-worker"
heavy_worker_app_name            = "func-heavy-worker"
heavy_worker_function_name       = "heavy_worker"
claim_check_worker_plan_name     = "asp-claim-check"
claim_check_worker_app_name      = "func-claim-check"
claim_check_worker_function_name = "consumer_worker"
