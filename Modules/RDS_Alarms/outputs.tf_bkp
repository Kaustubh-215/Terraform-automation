output "rds_cpu_alarm_name" {
  value       = length(aws_cloudwatch_metric_alarm.rds_cpu) > 0 ? aws_cloudwatch_metric_alarm.rds_cpu[0].alarm_name : null
  description = "RDS CPU alarm name"
}

output "rds_connection_alarm_name" {
  value       = length(aws_cloudwatch_metric_alarm.rds_connection) > 0 ? aws_cloudwatch_metric_alarm.rds_connection[0].alarm_name : null
  description = "RDS Connection alarm name"
}
