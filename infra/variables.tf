# General
variable "rg_name" { type = string }
variable "deployment_id" { type = string }
variable "region" { type = string }
variable "file_size_threshold" { type = number }

# Storage
variable "main_storage_account_name" { type = string }
variable "main_storage_container_name" { type = string }
variable "main_storage_uami_name" { type = string }
variable "dlq_storage_account_name" { type = string }
variable "dlq_storage_container_name" { type = string }
variable "dispatcher_storage_account_name" { type = string }
variable "lite_worker_storage_account_name" { type = string }
variable "heavy_worker_storage_account_name" { type = string }
variable "claim_check_worker_storage_account_name" { type = string }

# Monitoring
variable "la_namespace_name" { type = string }
variable "custom_log_table_name" { type = string }
variable "data_collection_endpoint_name" { type = string }
variable "data_collection_rule_name" { type = string }
variable "dispatcher_app_insights_name" { type = string }
variable "lite_worker_app_insights_name" { type = string }
variable "heavy_worker_app_insights_name" { type = string }
variable "claim_check_worker_app_insights_name" { type = string }

# Messaging
variable "oportunistic_batching_sb_namespace_name" { type = string }
variable "oportunistic_batching_sb_topic_name" { type = string }
variable "lite_worker_subscription_name" { type = string }
variable "heavy_worker_subscription_name" { type = string }
variable "claim_check_worker_subscription_name" { type = string }
variable "event_grid_name" { type = string }
variable "event_grid_topic_name" { type = string }
variable "oportunistic_batching_event_grid_subscription_name" { type = string }
variable "claim_check_event_grid_subscription_name" { type = string }
variable "enable_event_grid_subscription" { type = bool }
variable "claim_check_sb_namespace_name" { type = string }
variable "claim_check_sb_topic_name" { type = string }

# Compute
variable "dispatcher_plan_name" { type = string }
variable "dispatcher_app_name" { type = string }
variable "dispatcher_function_name" { type = string }
variable "lite_worker_plan_name" { type = string }
variable "lite_worker_app_name" { type = string }
variable "lite_worker_function_name" { type = string }
variable "heavy_worker_plan_name" { type = string }
variable "heavy_worker_app_name" { type = string }
variable "heavy_worker_function_name" { type = string }
variable "claim_check_worker_plan_name" { type = string }
variable "claim_check_worker_app_name" { type = string }
variable "claim_check_worker_function_name" { type = string }
