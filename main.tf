#### Writer Alarms ####


module "west_instance_01_writer" {
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = var.west_instance["West_instance_01"].writer.rds_role
  rds_db_cluster_identifier = var.west_instance["West_instance_01"].writer.rds_db_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-West_instance_01-writer"
  environment_name          = var.environment_name

  rds_cpu_threshold             = var.west_instance["West_instance_01"].writer.rds_cpu_threshold
  rds_cpu_alarm_config          = var.west_instance["West_instance_01"].writer.rds_cpu_alarm_config
  rds_cpu_treat_missing_data    = var.west_instance["West_instance_01"].writer.rds_cpu_treat_missing_data
  rds_cpu_comparison_operator   = var.west_instance["West_instance_01"].writer.rds_cpu_comparison_operator
  rds_cpu_alarm_description     = var.west_instance["West_instance_01"].writer.rds_cpu_alarm_description
  enable_rds_cpu_alarm          = var.west_instance["West_instance_01"].writer.enable_rds_cpu_alarm
  rds_cpu_alarm_actions_enabled = var.west_instance["West_instance_01"].writer.rds_cpu_alarm_actions_enabled

  rds_connection_threshold             = var.west_instance["West_instance_01"].writer.rds_connection_threshold
  rds_connection_alarm_config          = var.west_instance["West_instance_01"].writer.rds_connection_alarm_config
  rds_connection_treat_missing_data    = var.west_instance["West_instance_01"].writer.rds_connection_treat_missing_data
  rds_connection_comparison_operator   = var.west_instance["West_instance_01"].writer.rds_connection_comparison_operator
  rds_connection_alarm_description     = var.west_instance["West_instance_01"].writer.rds_connection_alarm_description
  enable_rds_connection_alarm          = var.west_instance["West_instance_01"].writer.enable_rds_connection_alarm
  rds_connection_alarm_actions_enabled = var.west_instance["West_instance_01"].writer.rds_connection_alarm_actions_enabled

  alarm_actions = var.rds_alarm_actions
}



#### Reader Alarms ####


module "west_instance_01_reader" {
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = var.west_instance["West_instance_01"].reader.rds_role
  rds_db_cluster_identifier = var.west_instance["West_instance_01"].reader.rds_db_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-West_instance_01-reader"
  environment_name          = var.environment_name

  rds_cpu_threshold             = var.west_instance["West_instance_01"].reader.rds_cpu_threshold
  rds_cpu_alarm_config          = var.west_instance["West_instance_01"].reader.rds_cpu_alarm_config
  rds_cpu_treat_missing_data    = var.west_instance["West_instance_01"].reader.rds_cpu_treat_missing_data
  rds_cpu_comparison_operator   = var.west_instance["West_instance_01"].reader.rds_cpu_comparison_operator
  rds_cpu_alarm_description     = var.west_instance["West_instance_01"].reader.rds_cpu_alarm_description
  enable_rds_cpu_alarm          = var.west_instance["West_instance_01"].reader.enable_rds_cpu_alarm
  rds_cpu_alarm_actions_enabled = var.west_instance["West_instance_01"].reader.rds_cpu_alarm_actions_enabled

  rds_connection_threshold             = var.west_instance["West_instance_01"].reader.rds_connection_threshold
  rds_connection_alarm_config          = var.west_instance["West_instance_01"].reader.rds_connection_alarm_config
  rds_connection_treat_missing_data    = var.west_instance["West_instance_01"].reader.rds_connection_treat_missing_data
  rds_connection_comparison_operator   = var.west_instance["West_instance_01"].reader.rds_connection_comparison_operator
  rds_connection_alarm_description     = var.west_instance["West_instance_01"].reader.rds_connection_alarm_description
  enable_rds_connection_alarm          = var.west_instance["West_instance_01"].reader.enable_rds_connection_alarm
  rds_connection_alarm_actions_enabled = var.west_instance["West_instance_01"].reader.rds_connection_alarm_actions_enabled

  alarm_actions = var.rds_alarm_actions
}


#### SQS Alarms ####

module "sqs_alarms" {
  for_each         = var.sqs_queues
  source           = "./Modules/SQS_Alarms"
  queue_config     = each.value
  environment_name = var.environment_name
  alarm_actions    = var.sqs_alarm_actions
  tags             = var.tags
}









