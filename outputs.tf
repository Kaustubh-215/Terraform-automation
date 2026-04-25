############################
# Common SQS alarms 
################################

output "common_sqs_visible_alarm_names" {
  description = "Visible alarms for common queues"
  value       = [for k, m in module.sqs_alarms_common : m.sqs_visible_alarm_name]
}

output "common_sqs_deleted_alarm_names" {
  description = "Deleted alarms for common queues"
  value       = [for k, m in module.sqs_alarms_common : m.sqs_deleted_alarm_name]
}

output "common_sqs_oldest_alarm_names" {
  description = "Oldest alarms for common queues"
  value       = [for k, m in module.sqs_alarms_common : m.sqs_oldest_alarm_name]
}

output "common_sqs_math_alarm_names" {
  description = "Math alarms for common queues"
  value       = [for k, m in module.sqs_alarms_common : m.sqs_math_alarm_name]
}


############################
# Special SQS alarms 
################################

output "special_sqs_visible_alarm_names" {
  description = "Visible alarms for special queues"
  value       = [for k, m in module.sqs_alarms_special : m.sqs_visible_alarm_name]
}

output "special_sqs_deleted_alarm_names" {
  description = "Deleted alarms for special queues"
  value       = [for k, m in module.sqs_alarms_special : m.sqs_deleted_alarm_name]
}

output "special_sqs_oldest_alarm_names" {
  description = "Oldest alarms for special queues"
  value       = [for k, m in module.sqs_alarms_special : m.sqs_oldest_alarm_name]
}

output "special_sqs_math_alarm_names" {
  description = "Math alarms for special queues"
  value       = [for k, m in module.sqs_alarms_special : m.sqs_math_alarm_name]
}




##############################################
# Root outputs for common RDS alarms
##############################################

#output "common_rds_cpu_alarm_names" {
# value = flatten(
#  [for k, m in module.rds_alarms_common_writer : m.rds_cpu_alarm_name] ++
#  [for k, m in module.rds_alarms_common_reader : m.rds_cpu_alarm_name]
#)
#}

#output "common_rds_connections_alarm_names" {
# value = flatten(
#  [for k, m in module.rds_alarms_common_writer : m.rds_connections_alarm_name] ++
# [for k, m in module.rds_alarms_common_reader : m.rds_connections_alarm_name]
#)
#}

##############################################
# Root outputs for special RDS alarms
##############################################

#output "special_rds_cpu_alarm_names" {
# value = flatten([for k, m in module.rds_alarms_special : m.rds_cpu_alarm_name])
#}

#output "special_rds_connections_alarm_names" {
# value = flatten([for k, m in module.rds_alarms_special : m.rds_connections_alarm_name])
#}




##############################################
# Root outputs for common RDS alarms
##############################################

output "common_rds_cpu_alarm_names" {
  value = concat(
    [for k, m in module.rds_alarms_common_writer : m.rds_cpu_alarm_name],
    [for k, m in module.rds_alarms_common_reader : m.rds_cpu_alarm_name]
  )
}

output "common_rds_connections_alarm_names" {
  value = concat(
    [for k, m in module.rds_alarms_common_writer : m.rds_connections_alarm_name],
    [for k, m in module.rds_alarms_common_reader : m.rds_connections_alarm_name]
  )
}

##############################################
# Root outputs for special RDS alarms
##############################################

output "special_rds_cpu_alarm_names" {
  value = flatten([for k, m in module.rds_alarms_special : m.rds_cpu_alarm_name])
}

output "special_rds_connections_alarm_names" {
  value = flatten([for k, m in module.rds_alarms_special : m.rds_connections_alarm_name])
}


##### ASG #####

output "asg_common_cpu_alarm_names" {
  value = [for m in module.asg_alarms_common_cpu : m.alarm_name_cpu]
}

output "asg_common_more_than_alarm_names" {
  value = [for m in module.asg_alarms_common_more_than : m.alarm_name_more_than]
}

output "asg_common_less_than_alarm_names" {
  value = [for m in module.asg_alarms_common_less_than : m.alarm_name_less_than]
}

output "asg_special_cpu_alarm_names" {
  value = [for m in module.asg_alarms_special_cpu : m.alarm_name_cpu]
}

output "asg_special_more_than_alarm_names" {
  value = [for m in module.asg_alarms_special_more_than : m.alarm_name_more_than]
}

output "asg_special_less_than_alarm_names" {
  value = [for m in module.asg_alarms_special_less_than : m.alarm_name_less_than]
}


##############################################
# Common TG Outputs
##############################################
output "tg_common_unhealthy_alarms" {
  description = "List of common TG unhealthy host alarms"
  value       = [for m in module.tg_alarms_common_unhealthy : m.tg_unhealthy_hosts_alarm]
}

output "tg_common_response_time_alarms" {
  description = "List of common TG response time alarms"
  value       = [for m in module.tg_alarms_common_response_time : m.tg_response_time_alarm]
}

##############################################
# Special TG Outputs
##############################################
output "tg_special_unhealthy_alarms" {
  description = "List of special TG unhealthy host alarms"
  value       = [for m in module.tg_alarms_special_unhealthy : m.tg_unhealthy_hosts_alarm]
}

output "tg_special_response_time_alarms" {
  description = "List of special TG response time alarms"
  value       = [for m in module.tg_alarms_special_response_time : m.tg_response_time_alarm]
}
