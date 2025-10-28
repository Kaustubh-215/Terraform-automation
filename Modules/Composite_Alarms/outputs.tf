output "sqs_composite_alarm_name" {
  description = "Name of the SQS composite alarm"
  value       = aws_cloudwatch_composite_alarm.sqs_composite_alarm[0].alarm_name
}
