# CPU Alarm Outputs
#output "rds_cpu_alarm_name" {
#  description = "Name of the RDS CPU alarm"
#  value       = try(aws_cloudwatch_metric_alarm.rds_cpu[0].alarm_name, null)
#}
#
#output "rds_cpu_alarm_arn" {
 # description = "ARN of the RDS CPU alarm"
 # value       = try(aws_cloudwatch_metric_alarm.rds_cpu[0].arn, null)#
#}

# Connection Alarm Outputs
#output "rds_connection_alarm_name" {
 # description = "Name of the RDS DB connections alarm"
 # value       = try(aws_cloudwatch_metric_alarm.rds_connection[0].alarm_name, null)
#}

#output "rds_connection_alarm_arn" {
 # description = "ARN of the RDS DB connections alarm"
 # value       = try(aws_cloudwatch_metric_alarm.rds_connection[0].arn, null)
#}

output "rds_cpu_alarm_arns" {
 description = "ARNs of all RDS CPU alarms (writer + reader)"
 value       = { for k, v in aws_cloudwatch_metric_alarm.rds_cpu : k => v.arn }
}

output "rds_connection_alarm_arns" {
  description = "ARNs of all RDS DB connection alarms (writer + reader)"
  value       = { for k, v in aws_cloudwatch_metric_alarm.rds_connection : k => v.arn }
}
