#### RDS instance_01 Writer ####

output "instance_01_writer_cpu_alarm_name" {
  value = length(module.instance_01_writer_alarm) > 0 ? module.instance_01_writer_alarm[0].rds_cpu_alarm_name : null
}

output "instance_01_writer_connection_alarm_name" {
  value = length(module.instance_01_writer_alarm) > 0 ? module.instance_01_writer_alarm[0].rds_connection_alarm_name : null
}

#### RDS instance_01 Reader ####

output "instance_01_reader_cpu_alarm_name" {
  value = length(module.instance_01_reader_alarm) > 0 ? module.instance_01_reader_alarm[0].rds_cpu_alarm_name : null
}

output "instance_01_reader_connection_alarm_name" {
  value = length(module.instance_01_reader_alarm) > 0 ? module.instance_01_reader_alarm[0].rds_connection_alarm_name : null
}

#### RDS props_02 Writer ####

output "hkdev_us_west_2_props_02_writer_cpu_alarm_name" {
  value = length(module.hkdev_us_west_2_props_02_writer_alarm) > 0 ? module.hkdev_us_west_2_props_02_writer_alarm[0].rds_cpu_alarm_name : null
}

output "hkdev_us_west_2_props_02_writer_connection_alarm_name" {
  value = length(module.hkdev_us_west_2_props_02_writer_alarm) > 0 ? module.hkdev_us_west_2_props_02_writer_alarm[0].rds_connection_alarm_name : null
}

#### RDS props_02 Reader ####

output "hkdev_us_west_2_props_02_reader_cpu_alarm_name" {
  value = length(module.hkdev_us_west_2_props_02_reader_alarm) > 0 ? module.hkdev_us_west_2_props_02_reader_alarm[0].rds_cpu_alarm_name : null
}

output "hkdev_us_west_2_props_02_reader_connection_alarm_name" {
  value = length(module.hkdev_us_west_2_props_02_reader_alarm) > 0 ? module.hkdev_us_west_2_props_02_reader_alarm[0].rds_connection_alarm_name : null
}

#### RDS hk_gs_amer_prod_prop_02 Writer ####

output "hk_gs_amer_prod_prop_02_writer_cpu_alarm_name" {
  value = length(module.hk_gs_amer_prod_prop_02_writer_alarm) > 0 ? module.hk_gs_amer_prod_prop_02_writer_alarm[0].rds_cpu_alarm_name : null
}

output "hk_gs_amer_prod_prop_02_writer_connection_alarm_name" {
  value = length(module.hk_gs_amer_prod_prop_02_writer_alarm) > 0 ? module.hk_gs_amer_prod_prop_02_writer_alarm[0].rds_connection_alarm_name : null
}

#### RDS hk_gs_amer_prod_prop_02 Reader ####

output "hk_gs_amer_prod_prop_02_reader_cpu_alarm_name" {
  value = length(module.hk_gs_amer_prod_prop_02_reader_alarm) > 0 ? module.hk_gs_amer_prod_prop_02_reader_alarm[0].rds_cpu_alarm_name : null
}

output "hk_gs_amer_prod_prop_02_reader_connection_alarm_name" {
  value = length(module.hk_gs_amer_prod_prop_02_reader_alarm) > 0 ? module.hk_gs_amer_prod_prop_02_reader_alarm[0].rds_connection_alarm_name : null
}


#### RDS hk_dev_us-west-2_prop_03 Writer ####

output "props_03_writer_cpu_alarm_name" {
  value = length(module.props_03_writer_alarm) > 0 ? module.props_03_writer_alarm[0].rds_cpu_alarm_name : null
}

output "props_03_writer_connection_alarm_name" {
  value = length(module.props_03_writer_alarm) > 0 ? module.props_03_writer_alarm[0].rds_connection_alarm_name : null
}



#### RDS hk_dev_us-west-2_prop_03 Reader ####

output "props_03_reader_cpu_alarm_name" {
  value = length(module.props_03_reader_alarm) > 0 ? module.props_03_reader_alarm[0].rds_cpu_alarm_name : null
}

output "props_03_reader_connection_alarm_name" {
  value = length(module.props_03_reader_alarm) > 0 ? module.props_03_reader_alarm[0].rds_connection_alarm_name : null
}



#### SQS push-down-to-slave ####

output "sqs_push_down_to_slave_visible_alarm_name" {
  description = "SQS push down to slave visible messages alarm name"
  value       = length(module.sqs_push_down_to_slave_alarm) > 0 ? module.sqs_push_down_to_slave_alarm[0].sqs_visible_alarm_name : null
}

output "sqs_push_down_to_slave_oldest_alarm_name" {
  description = "SQS push down to slave oldest message alarm name"
  value       = length(module.sqs_push_down_to_slave_alarm) > 0 ? module.sqs_push_down_to_slave_alarm[0].sqs_oldest_alarm_name : null
}

output "sqs_push_down_to_slave_deleted_alarm_name" {
  description = "SQS NumberOfMessagesDeleted alarm name for push-down-to-slave queue"
  value       = length(module.sqs_push_down_to_slave_alarm) > 0 ? module.sqs_push_down_to_slave_alarm[0].sqs_deleted_alarm_name : null
}

#### SQS night-audit ####

output "sqs_night_audit_visible_alarm_name" {
  description = "SQS night audit visible messages alarm name"
  value       = length(module.sqs_night_audit_alarm) > 0 ? module.sqs_night_audit_alarm[0].sqs_visible_alarm_name : null
}

output "sqs_night_audit_oldest_alarm_name" {
  description = "SQS night audit oldest message alarm name"
  value       = length(module.sqs_night_audit_alarm) > 0 ? module.sqs_night_audit_alarm[0].sqs_oldest_alarm_name : null
}

output "sqs_night_audit_deleted_alarm_name" {
  description = "SQS NumberOfMessagesDeleted alarm name for night-audit queue"
  value       = length(module.sqs_night_audit_alarm) > 0 ? module.sqs_night_audit_alarm[0].sqs_deleted_alarm_name : null
}

#### SQS calendar-worker-0783 ####

output "calendar_worker_0783_visible_alarm" {
  value = length(module.sqs_rate_calendar_worker_0783_alarm) > 0 ? module.sqs_rate_calendar_worker_0783_alarm[0].sqs_visible_alarm_name : null
}

output "calendar_worker_0783_oldest_alarm" {
  value = length(module.sqs_rate_calendar_worker_0783_alarm) > 0 ? module.sqs_rate_calendar_worker_0783_alarm[0].sqs_oldest_alarm_name : null
}

output "calendar_worker_0783_deleted_alarm" {
  value = length(module.sqs_rate_calendar_worker_0783_alarm) > 0 ? module.sqs_rate_calendar_worker_0783_alarm[0].sqs_deleted_alarm_name : null
}

#### SQS calendar-worker-0784 ####

output "calendar_worker_0784_visible_alarm" {
  value = length(module.sqs_rate_calendar_worker_0784_alarm) > 0 ? module.sqs_rate_calendar_worker_0784_alarm[0].sqs_visible_alarm_name : null
}

output "calendar_worker_0784_oldest_alarm" {
  value = length(module.sqs_rate_calendar_worker_0784_alarm) > 0 ? module.sqs_rate_calendar_worker_0784_alarm[0].sqs_oldest_alarm_name : null
}

output "calendar_worker_0784_deleted_alarm" {
  value = length(module.sqs_rate_calendar_worker_0784_alarm) > 0 ? module.sqs_rate_calendar_worker_0784_alarm[0].sqs_deleted_alarm_name : null
}


###### Composite Alarms ######

output "sqs_composite_alarm_01_name" {
  value = var.enable_sqs_composite_alarm_01 ? module.sqs_composite_alarm_01.composite_alarm_name : null
}


output "sqs_composite_alarm_02_name" {
  value = var.enable_sqs_composite_alarm_02 ? module.sqs_composite_alarm_02.composite_alarm_name : null
}

#### ASG v4-reports CPU Alarm ####

output "asg_v4_reports_cpu_alarm_name" {
  value       = length(module.asg_v4_reports_cpu_alarm) > 0 ? module.asg_v4_reports_cpu_alarm[0].asg_cpu_alarm_name : null
  description = "CloudWatch alarm name for ASG v4-reports CPU utilization"
}

#### ASG v4-reports Desired Capacity Below Alarm ####

output "asg_v4_reports_desired_below_alarm_name" {
  value       = length(module.asg_v4_reports_desired_below_alarm) > 0 ? module.asg_v4_reports_desired_below_alarm[0].asg_desired_below_alarm_name : null
  description = "CloudWatch alarm name for ASG v4-reports desired capacity below threshold"
}

#### ASG v4-reports Desired Capacity Above Alarm ####

output "asg_v4_reports_desired_above_alarm_name" {
  value       = length(module.asg_v4_reports_desired_above_alarm) > 0 ? module.asg_v4_reports_desired_above_alarm[0].asg_desired_above_alarm_name : null
  description = "CloudWatch alarm name for ASG v4-reports desired capacity above threshold"
}



##### Slack notification #####


#output "lambda_function_name" {
#  value = module.slack_notifier_lambda.lambda_function_name
#}

#output "lambda_function_arn" {
# value = module.slack_notifier_lambda.lambda_function_arn
#}

