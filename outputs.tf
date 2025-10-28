output "instance_01_writer_cpu_alarm_name" {
  description = "RDS Writer CPU alarm name"
  value       = module.instance_01_writer_alarm.rds_cpu_alarm_name
}

output "instance_01_writer_connection_alarm_name" {
  description = "RDS Writer Connection alarm name"
  value       = module.instance_01_writer_alarm.rds_connection_alarm_name
}

output "instance_01_reader_cpu_alarm_name" {
  description = "RDS Reader CPU alarm name"
  value       = module.instance_01_reader_alarm.rds_cpu_alarm_name
}

output "instance_01_reader_connection_alarm_name" {
  description = "RDS Reader Connection alarm name"
  value       = module.instance_01_reader_alarm.rds_connection_alarm_name
}

output "sqs_push_down_to_slave_visible_alarm_name" {
  description = "SQS push down to slave visible messages alarm name"
  value       = module.sqs_push_down_to_slave_alarm.sqs_visible_alarm_name
}

output "sqs_push_down_to_slave_oldest_alarm_name" {
  description = "SQS push down to slave oldest message alarm name"
  value       = module.sqs_push_down_to_slave_alarm.sqs_oldest_alarm_name
}

output "sqs_push_down_to_slave_deleted_alarm_name" {
  description = "SQS NumberOfMessagesDeleted alarm name for push-down-to-slave queue"
  value       = module.sqs_push_down_to_slave_alarm.sqs_deleted_alarm_name
}

output "sqs_night_audit_visible_alarm_name" {
  description = "SQS night audit visible messages alarm name"
  value       = module.sqs_night_audit_alarm.sqs_visible_alarm_name
}

output "sqs_night_audit_oldest_alarm_name" {
  description = "SQS night audit oldest message alarm name"
  value       = module.sqs_night_audit_alarm.sqs_oldest_alarm_name
}

output "sqs_night_audit_deleted_alarm_name" {
  description = "SQS NumberOfMessagesDeleted alarm name for night-audit queue"
  value       = module.sqs_night_audit_alarm.sqs_deleted_alarm_name
}

output "calendar_worker_0783_visible_alarm" {
  value = module.sqs_rate_calendar_worker_0783_alarm.sqs_visible_alarm_name
}

output "calendar_worker_0783_oldest_alarm" {
  value = module.sqs_rate_calendar_worker_0783_alarm.sqs_oldest_alarm_name
}

output "calendar_worker_0783_deleted_alarm" {
  value = module.sqs_rate_calendar_worker_0783_alarm.sqs_deleted_alarm_name
}

#output "calendar_worker_0783_composite_alarm_name" {
# value = module.sqs_calendar_worker_0783_composite.sqs_composite_alarm_name
#}

output "calendar_worker_0784_visible_alarm" {
  value = module.sqs_rate_calendar_worker_0784_alarm.sqs_visible_alarm_name
}

output "calendar_worker_0784_oldest_alarm" {
  value = module.sqs_rate_calendar_worker_0784_alarm.sqs_oldest_alarm_name
}

output "calendar_worker_0784_deleted_alarm" {
  value = module.sqs_rate_calendar_worker_0784_alarm.sqs_deleted_alarm_name
}

#output "calendar_worker_0784_composite_alarm_name" {
# value = module.sqs_calendar_worker_0784_composite.sqs_composite_alarm_name
#}

output "asg_cpu_alarm_name" {
  description = "ASG CPU alarm name"
  value       = module.asg_cpu_alarm.asg_cpu_alarm_name
}

output "asg_desired_below_alarm_name" {
  description = "ASG desired below alarm name"
  value       = module.asg_desired_below_alarm.asg_desired_below_alarm_name
}

output "asg_desired_above_alarm_name" {
  description = "ASG desired above alarm name"
  value       = module.asg_desired_above_alarm.asg_desired_above_alarm_name
}
