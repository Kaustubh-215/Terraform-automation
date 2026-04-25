# Outputs per queue
############################################

output "sqs_visible_alarm_name" {
  value = try(aws_cloudwatch_metric_alarm.visible[0].alarm_name, null)
}

output "sqs_deleted_alarm_name" {
  value = try(aws_cloudwatch_metric_alarm.deleted[0].alarm_name, null)
}

output "sqs_oldest_alarm_name" {
  value = try(aws_cloudwatch_metric_alarm.oldest[0].alarm_name, null)
}

output "sqs_math_alarm_name" {
  value = try(aws_cloudwatch_metric_alarm.math[0].alarm_name, null)
}
