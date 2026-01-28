output "sqs_math_alarm_name" {
  description = "Name of the SQS math expression alarm"
  value       = try(aws_cloudwatch_metric_alarm.sqs_math[0].alarm_name, null)
}

output "sqs_math_alarm_arn" {
  description = "ARN of the SQS math expression alarm"
  value       = try(aws_cloudwatch_metric_alarm.sqs_math[0].arn, null)
}
