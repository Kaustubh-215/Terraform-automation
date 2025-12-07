provider "aws" {
  region  = var.region
  profile = var.aws_profile
}


####  RDS WRITER ALARMS  ####


module "instance_01_writer_alarm" {
  count                     = var.enable_instance_01_rds_alarm ? 1 : 0
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "WRITER"
  rds_db_cluster_identifier = var.instance_01_rds_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-${var.instance_01_rds_cluster_identifier}-WRITER"
  rds_cpu_threshold         = var.instance_01_writer_cpu_threshold
  rds_connection_threshold  = var.instance_01_writer_connection_threshold

  rds_cpu_alarm_config        = var.instance_01_writer_cpu_alarm_config
  rds_connection_alarm_config = var.instance_01_writer_connection_alarm_config

  rds_cpu_treat_missing_data         = var.instance_01_writer_cpu_treat_missing_data
  rds_cpu_comparison_operator        = var.instance_01_writer_cpu_comparison_operator
  rds_connection_comparison_operator = var.instance_01_writer_connection_comparison_operator

  rds_cpu_alarm_suffix                 = var.rds_cpu_alarm_suffix
  rds_connection_alarm_suffix          = var.rds_connection_alarm_suffix
  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.rds_cpu_alarm_description
  rds_connection_alarm_description     = var.rds_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_instance_01_rds_writer_cpu_alarm
  enable_rds_connection_alarm          = var.enable_instance_01_rds_writer_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.instance_01_rds_writer_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.instance_01_rds_writer_connection_alarm_actions_enabled
}


module "hkdev_us_west_2_props_02_writer_alarm" {
  count                     = var.enable_hkdev_us_west_2_props_02_rds_alarm ? 1 : 0
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "WRITER"
  rds_db_cluster_identifier = var.hkdev_us_west_2_props_02_rds_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-${var.hkdev_us_west_2_props_02_rds_cluster_identifier}-WRITER"
  rds_cpu_threshold         = var.hkdev_us_west_2_props_02_writer_cpu_threshold
  rds_connection_threshold  = var.hkdev_us_west_2_props_02_writer_connection_threshold

  rds_cpu_alarm_config        = var.hkdev_us_west_2_props_02_writer_cpu_alarm_config
  rds_connection_alarm_config = var.hkdev_us_west_2_props_02_writer_connection_alarm_config

  rds_cpu_treat_missing_data           = var.hkdev_us_west_2_props_02_writer_cpu_treat_missing_data
  rds_cpu_comparison_operator          = var.hkdev_us_west_2_props_02_writer_cpu_comparison_operator
  rds_connection_comparison_operator   = var.hkdev_us_west_2_props_02_writer_connection_comparison_operator
  rds_cpu_alarm_suffix                 = var.rds_cpu_alarm_suffix
  rds_connection_alarm_suffix          = var.rds_connection_alarm_suffix
  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.hkdev_us_west_2_props_02_rds_writer_cpu_alarm_description
  rds_connection_alarm_description     = var.hkdev_us_west_2_props_02_rds_writer_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_hkdev_us_west_2_props_02_rds_writer_cpu_alarm
  enable_rds_connection_alarm          = var.enable_hkdev_us_west_2_props_02_rds_writer_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.hkdev_us_west_2_props_02_rds_writer_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.hkdev_us_west_2_props_02_rds_writer_connection_alarm_actions_enabled
}



module "hk_gs_amer_prod_prop_02_writer_alarm" {
  count                     = var.enable_hk_gs_amer_prod_prop_02_rds_alarm ? 1 : 0
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "WRITER"
  rds_db_cluster_identifier = var.hk_gs_amer_prod_prop_02_rds_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-${var.hk_gs_amer_prod_prop_02_rds_cluster_identifier}-WRITER"

  rds_cpu_threshold        = var.hk_gs_amer_prod_prop_02_writer_cpu_threshold
  rds_connection_threshold = var.hk_gs_amer_prod_prop_02_writer_connection_threshold

  rds_cpu_alarm_config        = var.hk_gs_amer_prod_prop_02_writer_cpu_alarm_config
  rds_connection_alarm_config = var.hk_gs_amer_prod_prop_02_writer_connection_alarm_config

  rds_cpu_treat_missing_data         = var.hk_gs_amer_prod_prop_02_writer_cpu_treat_missing_data
  rds_cpu_comparison_operator        = var.hk_gs_amer_prod_prop_02_writer_cpu_comparison_operator
  rds_connection_comparison_operator = var.hk_gs_amer_prod_prop_02_writer_connection_comparison_operator
  rds_cpu_alarm_suffix               = var.rds_cpu_alarm_suffix
  rds_connection_alarm_suffix        = var.rds_connection_alarm_suffix

  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.hk_gs_amer_prod_prop_02_rds_writer_cpu_alarm_description
  rds_connection_alarm_description     = var.hk_gs_amer_prod_prop_02_rds_writer_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_hk_gs_amer_prod_prop_02_rds_writer_cpu_alarm
  enable_rds_connection_alarm          = var.enable_hk_gs_amer_prod_prop_02_rds_writer_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.hk_gs_amer_prod_prop_02_rds_writer_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.hk_gs_amer_prod_prop_02_rds_writer_connection_alarm_actions_enabled
}



module "props_03_writer_alarm" {
  count                     = var.enable_props_03_rds_alarm ? 1 : 0
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "WRITER"
  rds_db_cluster_identifier = var.props_03_rds_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-${var.props_03_rds_cluster_identifier}-WRITER"
  rds_cpu_threshold         = var.props_03_writer_cpu_threshold
  rds_connection_threshold  = var.props_03_writer_connection_threshold

  rds_cpu_alarm_config        = var.props_03_writer_cpu_alarm_config
  rds_connection_alarm_config = var.props_03_writer_connection_alarm_config

  rds_cpu_treat_missing_data           = var.props_03_writer_cpu_treat_missing_data
  rds_cpu_comparison_operator          = var.props_03_writer_cpu_comparison_operator
  rds_connection_comparison_operator   = var.props_03_writer_connection_comparison_operator
  rds_cpu_alarm_suffix                 = var.rds_cpu_alarm_suffix
  rds_connection_alarm_suffix          = var.rds_connection_alarm_suffix
  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.rds_cpu_alarm_description
  rds_connection_alarm_description     = var.rds_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_props_03_rds_writer_cpu_alarm
  enable_rds_connection_alarm          = var.enable_props_03_rds_writer_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.props_03_rds_writer_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.props_03_rds_writer_connection_alarm_actions_enabled
}


#### RDS READER ALARMS ####


module "instance_01_reader_alarm" {
  count                     = var.enable_instance_01_rds_alarm ? 1 : 0
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "READER"
  rds_db_cluster_identifier = var.instance_01_rds_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-${var.instance_01_rds_cluster_identifier}-READER"
  rds_cpu_threshold         = var.instance_01_reader_cpu_threshold
  rds_connection_threshold  = var.instance_01_reader_connection_threshold

  rds_cpu_alarm_config        = var.instance_01_reader_cpu_alarm_config
  rds_connection_alarm_config = var.instance_01_reader_connection_alarm_config

  rds_cpu_treat_missing_data           = var.instance_01_reader_cpu_treat_missing_data
  rds_cpu_comparison_operator          = var.instance_01_reader_cpu_comparison_operator
  rds_connection_comparison_operator   = var.instance_01_reader_connection_comparison_operator
  rds_cpu_alarm_suffix                 = var.rds_cpu_alarm_suffix
  rds_connection_alarm_suffix          = var.rds_connection_alarm_suffix
  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.rds_reader_cpu_alarm_description
  rds_connection_alarm_description     = var.rds_reader_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_instance_01_rds_reader_cpu_alarm
  enable_rds_connection_alarm          = var.enable_instance_01_rds_reader_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.instance_01_rds_reader_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.instance_01_rds_reader_connection_alarm_actions_enabled
}



module "hkdev_us_west_2_props_02_reader_alarm" {
  count                     = var.enable_hkdev_us_west_2_props_02_rds_alarm ? 1 : 0
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "READER"
  rds_db_cluster_identifier = var.hkdev_us_west_2_props_02_rds_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-${var.hkdev_us_west_2_props_02_rds_cluster_identifier}-READER"
  rds_cpu_threshold         = var.hkdev_us_west_2_props_02_reader_cpu_threshold
  rds_connection_threshold  = var.hkdev_us_west_2_props_02_reader_connection_threshold

  rds_cpu_alarm_config        = var.hkdev_us_west_2_props_02_reader_cpu_alarm_config
  rds_connection_alarm_config = var.hkdev_us_west_2_props_02_reader_connection_alarm_config

  rds_cpu_treat_missing_data           = var.hkdev_us_west_2_props_02_reader_cpu_treat_missing_data
  rds_cpu_comparison_operator          = var.hkdev_us_west_2_props_02_reader_cpu_comparison_operator
  rds_connection_comparison_operator   = var.hkdev_us_west_2_props_02_reader_connection_comparison_operator
  rds_cpu_alarm_suffix                 = var.rds_cpu_alarm_suffix
  rds_connection_alarm_suffix          = var.rds_connection_alarm_suffix
  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.hkdev_us_west_2_props_02_rds_reader_cpu_alarm_description
  rds_connection_alarm_description     = var.hkdev_us_west_2_props_02_rds_reader_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_hkdev_us_west_2_props_02_rds_reader_cpu_alarm
  enable_rds_connection_alarm          = var.enable_hkdev_us_west_2_props_02_rds_reader_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.hkdev_us_west_2_props_02_rds_reader_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.hkdev_us_west_2_props_02_rds_reader_connection_alarm_actions_enabled
}




module "hk_gs_amer_prod_prop_02_reader_alarm" {
  count                     = var.enable_hk_gs_amer_prod_prop_02_rds_alarm ? 1 : 0
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "READER"
  rds_db_cluster_identifier = var.hk_gs_amer_prod_prop_02_rds_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-${var.hk_gs_amer_prod_prop_02_rds_cluster_identifier}-READER"
  rds_cpu_threshold         = var.hk_gs_amer_prod_prop_02_reader_cpu_threshold
  rds_connection_threshold  = var.hk_gs_amer_prod_prop_02_reader_connection_threshold

  rds_cpu_alarm_config        = var.hk_gs_amer_prod_prop_02_reader_cpu_alarm_config
  rds_connection_alarm_config = var.hk_gs_amer_prod_prop_02_reader_connection_alarm_config

  rds_cpu_treat_missing_data           = var.hk_gs_amer_prod_prop_02_reader_cpu_treat_missing_data
  rds_cpu_comparison_operator          = var.hk_gs_amer_prod_prop_02_reader_cpu_comparison_operator
  rds_connection_comparison_operator   = var.hk_gs_amer_prod_prop_02_reader_connection_comparison_operator
  rds_cpu_alarm_suffix                 = var.rds_cpu_alarm_suffix
  rds_connection_alarm_suffix          = var.rds_connection_alarm_suffix
  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.hk_gs_amer_prod_prop_02_rds_reader_cpu_alarm_description
  rds_connection_alarm_description     = var.hk_gs_amer_prod_prop_02_rds_reader_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_hk_gs_amer_prod_prop_02_rds_reader_cpu_alarm
  enable_rds_connection_alarm          = var.enable_hk_gs_amer_prod_prop_02_rds_reader_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.hk_gs_amer_prod_prop_02_rds_reader_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.hk_gs_amer_prod_prop_02_rds_reader_connection_alarm_actions_enabled
}



module "props_03_reader_alarm" {
  count                     = var.enable_props_03_rds_alarm ? 1 : 0
  source                    = "./Modules/RDS_Alarms"
  type                      = "rds"
  rds_role                  = "reader"
  rds_db_cluster_identifier = var.props_03_rds_cluster_identifier
  alarm_prefix              = "${var.environment_name}-${var.region}-${var.props_03_rds_cluster_identifier}-READER"
  rds_cpu_threshold         = var.props_03_reader_cpu_threshold
  rds_connection_threshold  = var.props_03_reader_connection_threshold

  rds_cpu_alarm_config        = var.props_03_reader_cpu_alarm_config
  rds_connection_alarm_config = var.props_03_reader_connection_alarm_config

  rds_cpu_treat_missing_data           = var.props_03_reader_cpu_treat_missing_data
  rds_cpu_comparison_operator          = var.props_03_reader_cpu_comparison_operator
  rds_connection_comparison_operator   = var.props_03_reader_connection_comparison_operator
  rds_cpu_alarm_suffix                 = var.rds_cpu_alarm_suffix
  rds_connection_alarm_suffix          = var.rds_connection_alarm_suffix
  alarm_actions                        = var.rds_alarm_actions
  rds_cpu_alarm_description            = var.rds_cpu_alarm_description
  rds_connection_alarm_description     = var.rds_connection_alarm_description
  enable_rds_cpu_alarm                 = var.enable_props_03_rds_reader_cpu_alarm
  enable_rds_connection_alarm          = var.enable_props_03_rds_reader_connection_alarm
  rds_cpu_alarm_actions_enabled        = var.props_03_rds_reader_cpu_alarm_actions_enabled
  rds_connection_alarm_actions_enabled = var.props_03_rds_reader_connection_alarm_actions_enabled
}



#### SQS ALARMS  ####


module "sqs_push_down_to_slave_alarm" {
  count        = var.enable_sqs_push_down_to_slave_alarm ? 1 : 0
  source       = "./Modules/SQS_Alarms"
  type         = "sqs"
  alarm_prefix = "${var.environment_name}-${var.region}-${var.sqs_push_down_to_slave_queue_name}"
  queue_name   = var.sqs_push_down_to_slave_queue_name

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
  sqs_oldest_message_comparison_operator     = var.sqs_push_down_to_slave_oldest_message_comparison_operator
  sqs_deleted_comparison_operator            = var.sqs_push_down_to_slave_deleted_messages_comparison_operator
  sqs_visible_alarm_suffix                   = var.sqs_visible_alarm_suffix
  sqs_oldest_alarm_suffix                    = var.sqs_oldest_alarm_suffix
  sqs_deleted_alarm_suffix                   = var.sqs_deleted_alarm_suffix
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



module "sqs_night_audit_alarm" {
  count        = var.enable_sqs_night_audit_alarm ? 1 : 0
  source       = "./Modules/SQS_Alarms"
  type         = "sqs"
  alarm_prefix = "${var.environment_name}-${var.region}-${var.sqs_night_audit_queue_name}"
  queue_name   = var.sqs_night_audit_queue_name

  visible_threshold            = var.sqs_night_audit_visible_threshold
  oldest_message_age_threshold = var.sqs_night_audit_oldest_message_age_threshold
  deleted_messages_threshold   = var.sqs_night_audit_deleted_messages_threshold

  sqs_visible_alarm_config          = var.sqs_night_audit_visible_alarm_config
  sqs_oldest_alarm_config           = var.sqs_night_audit_oldest_alarm_config
  sqs_deleted_messages_alarm_config = var.sqs_night_audit_deleted_messages_alarm_config

  sqs_visible_treat_missing_data = var.sqs_night_audit_visible_treat_missing_data
  sqs_oldest_treat_missing_data  = var.sqs_night_audit_oldest_treat_missing_data
  sqs_deleted_treat_missing_data = var.sqs_night_audit_deleted_messages_treat_missing_data

  sqs_visible_comparison_operator            = var.sqs_night_audit_visible_comparison_operator
  sqs_oldest_message_comparison_operator     = var.sqs_night_audit_oldest_message_comparison_operator
  sqs_deleted_comparison_operator            = var.sqs_night_audit_deleted_messages_comparison_operator
  sqs_visible_alarm_suffix                   = var.sqs_visible_alarm_suffix
  sqs_oldest_alarm_suffix                    = var.sqs_oldest_alarm_suffix
  sqs_deleted_alarm_suffix                   = var.sqs_deleted_alarm_suffix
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
  count        = var.enable_sqs_rate_calendar_worker_0783_alarm ? 1 : 0
  source       = "./Modules/SQS_Alarms"
  type         = "sqs"
  alarm_prefix = "${var.environment_name}-${var.region}-${var.sqs_rate_calendar_worker_0783_queue_name}"
  queue_name   = var.sqs_rate_calendar_worker_0783_queue_name

  visible_threshold            = var.sqs_rate_calendar_worker_0783_visible_threshold
  oldest_message_age_threshold = var.sqs_rate_calendar_worker_0783_oldest_message_age_threshold
  deleted_messages_threshold   = var.sqs_rate_calendar_worker_0783_deleted_messages_threshold

  sqs_visible_alarm_config          = var.sqs_rate_calendar_worker_0783_visible_alarm_config
  sqs_oldest_alarm_config           = var.sqs_rate_calendar_worker_0783_oldest_alarm_config
  sqs_deleted_messages_alarm_config = var.sqs_rate_calendar_worker_0783_deleted_messages_alarm_config

  sqs_visible_treat_missing_data = var.sqs_rate_calendar_worker_0783_visible_treat_missing_data
  sqs_oldest_treat_missing_data  = var.sqs_rate_calendar_worker_0783_oldest_treat_missing_data
  sqs_deleted_treat_missing_data = var.sqs_rate_calendar_worker_0783_deleted_messages_treat_missing_data

  sqs_visible_comparison_operator            = var.sqs_rate_calendar_worker_0783_visible_comparison_operator
  sqs_oldest_message_comparison_operator     = var.sqs_rate_calendar_worker_0783_oldest_message_comparison_operator
  sqs_deleted_comparison_operator            = var.sqs_rate_calendar_worker_0783_deleted_messages_comparison_operator
  sqs_visible_alarm_suffix                   = var.sqs_visible_alarm_suffix
  sqs_oldest_alarm_suffix                    = var.sqs_oldest_alarm_suffix
  sqs_deleted_alarm_suffix                   = var.sqs_deleted_alarm_suffix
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
  count        = var.enable_sqs_rate_calendar_worker_0784_alarm ? 1 : 0
  source       = "./Modules/SQS_Alarms"
  type         = "sqs"
  alarm_prefix = "${var.environment_name}-${var.region}-${var.sqs_rate_calendar_worker_0784_queue_name}"
  queue_name   = var.sqs_rate_calendar_worker_0784_queue_name

  visible_threshold            = var.sqs_rate_calendar_worker_0784_visible_threshold
  oldest_message_age_threshold = var.sqs_rate_calendar_worker_0784_oldest_message_age_threshold
  deleted_messages_threshold   = var.sqs_rate_calendar_worker_0784_deleted_messages_threshold

  sqs_visible_alarm_config          = var.sqs_rate_calendar_worker_0784_visible_alarm_config
  sqs_oldest_alarm_config           = var.sqs_rate_calendar_worker_0784_oldest_alarm_config
  sqs_deleted_messages_alarm_config = var.sqs_rate_calendar_worker_0784_deleted_messages_alarm_config

  sqs_visible_treat_missing_data = var.sqs_rate_calendar_worker_0784_visible_treat_missing_data
  sqs_oldest_treat_missing_data  = var.sqs_rate_calendar_worker_0784_oldest_treat_missing_data
  sqs_deleted_treat_missing_data = var.sqs_rate_calendar_worker_0784_deleted_messages_treat_missing_data

  sqs_visible_comparison_operator            = var.sqs_rate_calendar_worker_0784_visible_comparison_operator
  sqs_oldest_message_comparison_operator     = var.sqs_rate_calendar_worker_0784_oldest_message_comparison_operator
  sqs_deleted_comparison_operator            = var.sqs_rate_calendar_worker_0784_deleted_messages_comparison_operator
  sqs_visible_alarm_suffix                   = var.sqs_visible_alarm_suffix
  sqs_oldest_alarm_suffix                    = var.sqs_oldest_alarm_suffix
  sqs_deleted_alarm_suffix                   = var.sqs_deleted_alarm_suffix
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


module "sqs_composite_alarm_01" {
  source                          = "./Modules/Composite_Alarms"
  enabled                         = var.enable_sqs_composite_alarm_01
  composite_alarm_name            = var.sqs_composite_alarm_01_name
  composite_alarm_description     = var.sqs_composite_alarm_01_description
  composite_alarm_actions_enabled = var.sqs_composite_alarm_01_actions_enabled
  composite_alarm_rule            = var.sqs_composite_alarm_01_rule
  alarm_actions                   = var.sqs_alarm_actions
}



module "sqs_composite_alarm_02" {
  source                          = "./Modules/Composite_Alarms"
  enabled                         = var.enable_sqs_composite_alarm_02
  composite_alarm_name            = var.sqs_composite_alarm_02_name
  composite_alarm_description     = var.sqs_composite_alarm_02_description
  composite_alarm_actions_enabled = var.sqs_composite_alarm_02_actions_enabled
  composite_alarm_rule            = var.sqs_composite_alarm_02_rule
  alarm_actions                   = var.sqs_alarm_actions
}



###### ASG v4 reports #####

module "asg_v4_reports_cpu_alarm" {
  count        = var.enable_asg_v4_reports_cpu_alarm ? 1 : 0
  source       = "./Modules/ASG_Alarms"
  type         = "asg_cpu"
  alarm_prefix = "${var.environment_name}-${var.region}-${var.v4_reports_asg_name}"
  asg_name     = var.v4_reports_asg_name

  asg_cpu_threshold             = var.v4_reports_asg_cpu_threshold
  asg_cpu_alarm_config          = var.v4_reports_asg_cpu_alarm_config
  asg_cpu_comparison_operator   = var.v4_reports_asg_cpu_comparison_operator
  asg_cpu_treat_missing_data    = var.v4_reports_asg_cpu_treat_missing_data
  asg_cpu_alarm_suffix          = var.asg_cpu_alarm_suffix
  alarm_actions                 = var.asg_alarm_actions
  asg_cpu_alarm_description     = var.v4_reports_asg_cpu_alarm_description
  enable_asg_cpu_alarm          = var.enable_asg_v4_reports_cpu_alarm
  asg_cpu_alarm_actions_enabled = var.v4_reports_asg_cpu_alarm_actions_enabled
}

#### ASG v4-reports Desired Capacity Below Alarm ####

module "asg_v4_reports_desired_below_alarm" {
  count        = var.enable_asg_v4_reports_desired_below_alarm ? 1 : 0
  source       = "./Modules/ASG_Alarms"
  type         = "asg_desired_below"
  alarm_prefix = "${var.environment_name}-${var.region}-${var.v4_reports_asg_name}"
  asg_name     = var.v4_reports_asg_name

  asg_desired_below_threshold             = var.v4_reports_asg_desired_below_threshold
  asg_desired_below_alarm_config          = var.v4_reports_asg_desired_below_alarm_config
  asg_desired_below_comparison_operator   = var.v4_reports_asg_desired_below_comparison_operator
  asg_desired_below_treat_missing_data    = var.v4_reports_asg_desired_below_treat_missing_data
  asg_desired_below_alarm_suffix          = var.asg_desired_below_alarm_suffix
  alarm_actions                           = var.asg_alarm_actions
  asg_desired_below_alarm_description     = var.v4_reports_asg_desired_below_alarm_description
  enable_asg_desired_below_alarm          = var.enable_asg_v4_reports_desired_below_alarm
  asg_desired_below_alarm_actions_enabled = var.v4_reports_asg_desired_below_alarm_actions_enabled
}

#### ASG v4-reports Desired Capacity Above Alarm ####

module "asg_v4_reports_desired_above_alarm" {
  count        = var.enable_asg_v4_reports_desired_above_alarm ? 1 : 0
  source       = "./Modules/ASG_Alarms"
  type         = "asg_desired_above"
  alarm_prefix = "${var.environment_name}-${var.region}-${var.v4_reports_asg_name}"
  asg_name     = var.v4_reports_asg_name

  asg_desired_above_threshold             = var.v4_reports_asg_desired_above_threshold
  asg_desired_above_alarm_config          = var.v4_reports_asg_desired_above_alarm_config
  asg_desired_above_comparison_operator   = var.v4_reports_asg_desired_above_comparison_operator
  asg_desired_above_treat_missing_data    = var.v4_reports_asg_desired_above_treat_missing_data
  asg_desired_above_alarm_suffix          = var.asg_desired_above_alarm_suffix
  alarm_actions                           = var.asg_alarm_actions
  asg_desired_above_alarm_description     = var.v4_reports_asg_desired_above_alarm_description
  enable_asg_desired_above_alarm          = var.enable_asg_v4_reports_desired_above_alarm
  asg_desired_above_alarm_actions_enabled = var.v4_reports_asg_desired_above_alarm_actions_enabled
}




