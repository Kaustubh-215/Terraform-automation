output "tg_unhealthy_hosts_alarm" {
  description = "Target Group unhealthy hosts alarm name"
  value       = aws_cloudwatch_metric_alarm.unhealthy_hosts[*].alarm_name
}

output "tg_response_time_alarm" {
  description = "Target Group response time alarm name"
  value       = aws_cloudwatch_metric_alarm.response_time[*].alarm_name
}
