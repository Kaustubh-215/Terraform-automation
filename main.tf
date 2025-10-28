provider "aws" {
  region  = var.region
  profile = var.aws_profile
}

# RDS Writer alarms
module "instance_01_writer_alarm" {
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "WRITER"
  rds_db_cluster_identifier = "HK-instance-01"
  alarm_prefix              = "HK-${var.env_name}-${var.region}-instance-01-RDS-WRITER"

  rds_cpu_threshold        = var.instance_01_writer_cpu_threshold
  rds_connection_threshold = var.instance_01_writer_connection_threshold

  rds_cpu_alarm_config        = var.instance_01_writer_cpu_alarm_config
  rds_connection_alarm_config = var.instance_01_writer_connection_alarm_config

  rds_cpu_treat_missing_data         = var.instance_01_writer_cpu_treat_missing_data
  rds_cpu_comparison_operator        = var.instance_01_writer_cpu_comparison_operator
  rds_connection_comparison_operator = var.instance_01_writer_connection_comparison_operator

  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.rds_cpu_alarm_description
  rds_connection_alarm_description     = var.rds_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_instance_01_rds_writer_cpu_alarm
  enable_rds_connection_alarm          = var.enable_instance_01_rds_writer_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.instance_01_rds_writer_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.instance_01_rds_writer_connection_alarm_actions_enabled
}

# RDS Reader alarms
module "instance_01_reader_alarm" {
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "READER"
  rds_db_cluster_identifier = "HK-instance-01"
  alarm_prefix              = "HK-${var.env_name}-${var.region}-instance-01-RDS-READER"

  rds_cpu_threshold        = var.instance_01_reader_cpu_threshold
  rds_connection_threshold = var.instance_01_reader_connection_threshold

  rds_cpu_alarm_config        = var.instance_01_reader_cpu_alarm_config
  rds_connection_alarm_config = var.instance_01_reader_connection_alarm_config

  rds_cpu_treat_missing_data         = var.instance_01_reader_cpu_treat_missing_data
  rds_cpu_comparison_operator        = var.instance_01_reader_cpu_comparison_operator
  rds_connection_comparison_operator = var.instance_01_reader_connection_comparison_operator

  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.rds_cpu_alarm_description
  rds_connection_alarm_description     = var.rds_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_instance_01_rds_reader_cpu_alarm
  enable_rds_connection_alarm          = var.enable_instance_01_rds_reader_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.instance_01_rds_reader_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.instance_01_rds_reader_connection_alarm_actions_enabled
}

# SQS push-down-to-slave alarms
module "sqs_push_down_to_slave_alarm" {
  source       = "./Modules/SQS_Alarms"
  type         = "sqs"
  alarm_prefix = "HK-${var.env_name}-${var.region}-sqs-push-down-to-slave"
  queue_name   = "sqs-push-down-to-slave"

  visible_threshold            = var.sqs_push_down_to_slave_visible_threshold
  oldest_message_age_threshold = var.sqs_push_down_to_slave_oldest_message_age_threshold
  deleted_messages_threshold   = var.sqs_push_down_to_slave_deleted_messages_threshold

  sqs_visible_alarm_config          = var.sqs_push_down_to_slave_visible_alarm_config
  sqs_oldest_alarm_config           = var.sqs_push_down_to_slave_oldest_alarm_config
  sqs_deleted_messages_alarm_config = var.sqs_push_down_to_slave_deleted_messages_alarm_config

  sqs_visible_treat_missing_data = var.sqs_push_down_to_slave_visible_treat_missing_data
  sqs_oldest_treat_missing_data  = var.sqs_push_down_to_slave_oldest_treat_missing_data
  sqs_deleted_treat_missing_data = var.sqs_push_down_to_slave_deleted_messages_treat_missing_data

  sqs_visible_comparison_operator            = var.sqs_push_down_to_slave_visible_comparison_operator
  sqs_deleted_comparison_operator            = var.sqs_push_down_to_slave_deleted_messages_comparison_operator
  sqs_oldest_message_comparison_operator     = var.sqs_push_down_to_slave_oldest_message_comparison_operator
  alarm_actions                              = var.sqs_alarm_actions
  sqs_visible_messages_alarm_description     = var.sqs_push_down_to_slave_visible_messages_alarm_description
  sqs_oldest_messages_alarm_description      = var.sqs_push_down_to_slave_oldest_messages_alarm_description
  sqs_deleted_messages_alarm_description     = var.sqs_push_down_to_slave_deleted_messages_alarm_description
  enable_sqs_visible_messages_alarm          = var.enable_sqs_push_down_to_slave_visible_messages_alarm
  enable_sqs_oldest_messages_alarm           = var.enable_sqs_push_down_to_slave_oldest_messages_alarm
  enable_sqs_deleted_messages_alarm          = var.enable_sqs_push_down_to_slave_deleted_messages_alarm
  sqs_visible_messages_alarm_actions_enabled = var.sqs_push_down_to_slave_visible_messages_alarm_actions_enabled
  sqs_oldest_messages_alarm_actions_enabled  = var.sqs_push_down_to_slave_oldest_messages_alarm_actions_enabled
  sqs_deleted_messages_alarm_actions_enabled = var.sqs_push_down_to_slave_deleted_messages_alarm_actions_enabled
}

# SQS night-audit alarms
module "sqs_night_audit_alarm" {
  source       = "./Modules/SQS_Alarms"
  type         = "sqs"
  alarm_prefix = "HK-${var.env_name}-${var.region}-sqs-night-audit"
  queue_name   = "sqs-night-audit"

  visible_threshold            = var.sqs_night_audit_visible_threshold
  oldest_message_age_threshold = var.sqs_night_audit_oldest_message_age_threshold
  deleted_messages_threshold   = var.sqs_night_audit_deleted_messages_threshold

  sqs_visible_alarm_config          = var.sqs_night_audit_visible_alarm_config
  sqs_oldest_alarm_config           = var.sqs_night_audit_oldest_alarm_config
  sqs_deleted_messages_alarm_config = var.sqs_night_audit_deleted_messages_alarm_config

  sqs_visible_treat_missing_data = var.sqs_night_audit_visible_treat_missing_data
  sqs_oldest_treat_missing_data  = var.sqs_night_audit_oldest_treat_missing_data
  sqs_deleted_treat_missing_data = var.sqs_night_audit_deleted_messages_treat_missing_data

  sqs_visible_comparison_operator        = var.sqs_night_audit_visible_comparison_operator
  sqs_oldest_message_comparison_operator = var.sqs_night_audit_oldest_message_comparison_operator
  sqs_deleted_comparison_operator        = var.sqs_night_audit_deleted_messages_comparison_operator

  alarm_actions                              = var.sqs_alarm_actions
  sqs_visible_messages_alarm_description     = var.sqs_night_audit_visible_messages_alarm_description
  sqs_oldest_messages_alarm_description      = var.sqs_night_audit_oldest_messages_alarm_description
  sqs_deleted_messages_alarm_description     = var.sqs_night_audit_deleted_messages_alarm_description
  enable_sqs_visible_messages_alarm          = var.enable_sqs_night_audit_visible_messages_alarm
  enable_sqs_oldest_messages_alarm           = var.enable_sqs_night_audit_oldest_messages_alarm
  enable_sqs_deleted_messages_alarm          = var.enable_sqs_night_audit_deleted_messages_alarm
  sqs_visible_messages_alarm_actions_enabled = var.sqs_night_audit_visible_messages_alarm_actions_enabled
  sqs_oldest_messages_alarm_actions_enabled  = var.sqs_night_audit_oldest_messages_alarm_actions_enabled
  sqs_deleted_messages_alarm_actions_enabled = var.sqs_night_audit_deleted_messages_alarm_actions_enabled
}


module "sqs_rate_calendar_worker_0783_alarm" {
  source       = "./Modules/SQS_Alarms"
  type         = "sqs"
  alarm_prefix = "HK-${var.env_name}-${var.region}-sqs-rate-calendar-worker-0783"
  queue_name   = "hk-sqs-rate-calendar-worker-0783"

  visible_threshold            = var.sqs_rate_calendar_worker_0783_visible_threshold
  oldest_message_age_threshold = var.sqs_rate_calendar_worker_0783_oldest_message_age_threshold
  deleted_messages_threshold   = var.sqs_rate_calendar_worker_0783_deleted_messages_threshold

  sqs_visible_alarm_config          = var.sqs_rate_calendar_worker_0783_visible_alarm_config
  sqs_oldest_alarm_config           = var.sqs_rate_calendar_worker_0783_oldest_alarm_config
  sqs_deleted_messages_alarm_config = var.sqs_rate_calendar_worker_0783_deleted_messages_alarm_config

  sqs_visible_treat_missing_data = var.sqs_rate_calendar_worker_0783_visible_treat_missing_data
  sqs_oldest_treat_missing_data  = var.sqs_rate_calendar_worker_0783_oldest_treat_missing_data
  sqs_deleted_treat_missing_data = var.sqs_rate_calendar_worker_0783_deleted_messages_treat_missing_data

  sqs_visible_comparison_operator        = var.sqs_rate_calendar_worker_0783_visible_comparison_operator
  sqs_deleted_comparison_operator        = var.sqs_rate_calendar_worker_0783_deleted_messages_comparison_operator
  sqs_oldest_message_comparison_operator = var.sqs_rate_calendar_worker_0783_oldest_message_comparison_operator

  unit = var.unit
  # unit = contains(var.queue_name, "hk-sqs-rate-calendar-worker") ? var.unit : null

  alarm_actions                              = var.sqs_alarm_actions
  sqs_visible_messages_alarm_description     = var.sqs_rate_calendar_worker_0783_visible_messages_alarm_description
  sqs_oldest_messages_alarm_description      = var.sqs_rate_calendar_worker_0783_oldest_messages_alarm_description
  sqs_deleted_messages_alarm_description     = var.sqs_rate_calendar_worker_0783_deleted_messages_alarm_description
  enable_sqs_visible_messages_alarm          = var.enable_sqs_rate_calendar_worker_0783_visible_messages_alarm
  enable_sqs_oldest_messages_alarm           = var.enable_sqs_rate_calendar_worker_0783_oldest_messages_alarm
  enable_sqs_deleted_messages_alarm          = var.enable_sqs_rate_calendar_worker_0783_deleted_messages_alarm
  sqs_visible_messages_alarm_actions_enabled = var.sqs_rate_calendar_worker_0783_visible_messages_alarm_actions_enabled
  sqs_oldest_messages_alarm_actions_enabled  = var.sqs_rate_calendar_worker_0783_oldest_messages_alarm_actions_enabled
  sqs_deleted_messages_alarm_actions_enabled = var.sqs_rate_calendar_worker_0783_deleted_messages_alarm_actions_enabled
}


module "sqs_rate_calendar_worker_0784_alarm" {
  source       = "./Modules/SQS_Alarms"
  type         = "sqs"
  alarm_prefix = "HK-${var.env_name}-${var.region}-sqs-rate-calendar-worker-0784"
  queue_name   = "hk-sqs-rate-calendar-worker-0784"

  visible_threshold            = var.sqs_rate_calendar_worker_0784_visible_threshold
  oldest_message_age_threshold = var.sqs_rate_calendar_worker_0784_oldest_message_age_threshold
  deleted_messages_threshold   = var.sqs_rate_calendar_worker_0784_deleted_messages_threshold

  sqs_visible_alarm_config          = var.sqs_rate_calendar_worker_0784_visible_alarm_config
  sqs_oldest_alarm_config           = var.sqs_rate_calendar_worker_0784_oldest_alarm_config
  sqs_deleted_messages_alarm_config = var.sqs_rate_calendar_worker_0784_deleted_messages_alarm_config

  sqs_visible_treat_missing_data = var.sqs_rate_calendar_worker_0784_visible_treat_missing_data
  sqs_oldest_treat_missing_data  = var.sqs_rate_calendar_worker_0784_oldest_treat_missing_data
  sqs_deleted_treat_missing_data = var.sqs_rate_calendar_worker_0784_deleted_messages_treat_missing_data

  sqs_visible_comparison_operator        = var.sqs_rate_calendar_worker_0784_visible_comparison_operator
  sqs_deleted_comparison_operator        = var.sqs_rate_calendar_worker_0784_deleted_messages_comparison_operator
  sqs_oldest_message_comparison_operator = var.sqs_rate_calendar_worker_0784_oldest_message_comparison_operator

  unit = var.unit
  # unit = contains(var.queue_name, "hk-sqs-rate-calendar-worker") ? var.unit : null

  alarm_actions                              = var.sqs_alarm_actions
  sqs_visible_messages_alarm_description     = var.sqs_rate_calendar_worker_0784_visible_messages_alarm_description
  sqs_oldest_messages_alarm_description      = var.sqs_rate_calendar_worker_0784_oldest_messages_alarm_description
  sqs_deleted_messages_alarm_description     = var.sqs_rate_calendar_worker_0784_deleted_messages_alarm_description
  enable_sqs_visible_messages_alarm          = var.enable_sqs_rate_calendar_worker_0784_visible_messages_alarm
  enable_sqs_oldest_messages_alarm           = var.enable_sqs_rate_calendar_worker_0784_oldest_messages_alarm
  enable_sqs_deleted_messages_alarm          = var.enable_sqs_rate_calendar_worker_0784_deleted_messages_alarm
  sqs_visible_messages_alarm_actions_enabled = var.sqs_rate_calendar_worker_0784_visible_messages_alarm_actions_enabled
  sqs_oldest_messages_alarm_actions_enabled  = var.sqs_rate_calendar_worker_0784_oldest_messages_alarm_actions_enabled
  sqs_deleted_messages_alarm_actions_enabled = var.sqs_rate_calendar_worker_0784_deleted_messages_alarm_actions_enabled
}



### Composite Alarm ###

module "sqs_rate_calendar_worker_alarm" {
  source = "./Modules/Composite_Alarms"

  create_composite_alarm          = var.enable_sqs_rate_calendar_worker_composite_alarm
  composite_alarm_name            = var.sqs_rate_calendar_worker_composite_alarm_name
  composite_alarm_description     = var.sqs_rate_calendar_worker_composite_alarm_description
  alarm_actions                   = var.sqs_alarm_actions
  composite_alarm_actions_enabled = var.sqs_rate_calendar_worker_composite_alarm_actions_enabled
  composite_alarm_rule = trimspace(<<EOT
(
 (ALARM("HK-dev-us-west-2-sqs-rate-calendar-worker-0783-Queue-00-Deletion-Rate") AND ALARM("HK-dev-us-west-2-sqs-rate-calendar-worker-0783-Queue-Visible-Messages")) OR
 (ALARM("HK-dev-us-west-2-sqs-rate-calendar-worker-0784-Queue-00-Deletion-Rate") AND ALARM("HK-dev-us-west-2-sqs-rate-calendar-worker-0784-Queue-Visible-Messages"))
)
EOT
  )

}

### ASG Alarm ###

module "asg_cpu_alarm" {
  source       = "./Modules/ASG_Alarms"
  type         = "asg_cpu"
  alarm_prefix = "HK-SEV-1-${var.env_name}-ASG-v4-reports"
  asg_name     = "v4-reports"

  asg_cpu_threshold           = var.asg_cpu_threshold
  asg_cpu_alarm_config        = var.asg_cpu_alarm_config
  asg_cpu_comparison_operator = var.asg_cpu_comparison_operator
  asg_cpu_treat_missing_data  = var.asg_cpu_treat_missing_data

  alarm_actions                 = var.asg_alarm_actions
  asg_cpu_alarm_description     = var.asg_cpu_alarm_description
  enable_asg_cpu_alarm          = var.enable_asg_v4_reports_cpu_alarm
  asg_cpu_alarm_actions_enabled = var.asg_v4_reports_cpu_alarm_actions_enabled
}

module "asg_desired_below_alarm" {
  source       = "./Modules/ASG_Alarms"
  type         = "asg_desired_below"
  alarm_prefix = "HK-SEV-1-${var.env_name}-${var.region}-ASG-v4-reports"
  asg_name     = "v4-reports"

  asg_desired_below_threshold           = var.asg_desired_below_threshold
  asg_desired_below_alarm_config        = var.asg_desired_below_alarm_config
  asg_desired_below_comparison_operator = var.asg_desired_below_comparison_operator
  asg_desired_below_treat_missing_data  = var.asg_desired_below_treat_missing_data

  alarm_actions                           = var.asg_alarm_actions
  asg_desired_below_alarm_description     = var.asg_desired_below_alarm_description
  enable_asg_desired_below_alarm          = var.enable_asg_v4_reports_desired_below_alarm
  asg_desired_below_alarm_actions_enabled = var.asg_v4_reports_desired_below_alarm_actions_enabled
}


module "asg_desired_above_alarm" {
  source       = "./Modules/ASG_Alarms"
  type         = "asg_desired_above"
  alarm_prefix = "HK-SEV-1-${var.env_name}-${var.region}-ASG-v4-reports"
  asg_name     = "v4-reports"

  asg_desired_above_threshold           = var.asg_desired_above_threshold
  asg_desired_above_alarm_config        = var.asg_desired_above_alarm_config
  asg_desired_above_comparison_operator = var.asg_desired_above_comparison_operator
  asg_desired_above_treat_missing_data  = var.asg_desired_above_treat_missing_data

  alarm_actions                           = var.asg_alarm_actions
  asg_desired_above_alarm_description     = var.asg_desired_above_alarm_description
  enable_asg_desired_above_alarm          = var.enable_asg_v4_reports_desired_above_alarm
  asg_desired_above_alarm_actions_enabled = var.asg_v4_reports_desired_above_alarm_actions_enabled
}
