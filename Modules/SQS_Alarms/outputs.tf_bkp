output "sqs_visible_alarm_name" {
  value       = length(aws_cloudwatch_metric_alarm.sqs_visible) > 0 ? aws_cloudwatch_metric_alarm.sqs_visible[0].alarm_name : null
  description = "SQS visible messages alarm name"
}

output "sqs_oldest_alarm_name" {
  value       = length(aws_cloudwatch_metric_alarm.sqs_oldest) > 0 ? aws_cloudwatch_metric_alarm.sqs_oldest[0].alarm_name : null
  description = "SQS oldest message alarm name"
}

output "sqs_deleted_alarm_name" {
  description = "CloudWatch alarm name for NumberOfMessagesDeleted"
  value       = length(aws_cloudwatch_metric_alarm.sqs_deleted) > 0 ? aws_cloudwatch_metric_alarm.sqs_deleted[0].alarm_name : null
}
