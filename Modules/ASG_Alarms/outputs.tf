
#output "asg_cpu_alarm_name" {
#  value       = length(aws_cloudwatch_metric_alarm.asg_cpu) > 0 ? aws_cloudwatch_metric_alarm.asg_cpu[0].alarm_name : null
#  description = "ASG CPU alarm name"
#}

#output "asg_desired_below_alarm_name" {
#  value       = length(aws_cloudwatch_metric_alarm.asg_desired_below) > 0 ? aws_cloudwatch_metric_alarm.asg_desired_below[0].alarm_name : null
#  description = "ASG Less than desired count alarm name"
#}

#output "asg_desired_above_alarm_name" {
#  value       = length(aws_cloudwatch_metric_alarm.asg_desired_above) > 0 ? aws_cloudwatch_metric_alarm.asg_desired_above[0].alarm_name : null
#  description = "ASG More than desired count alarm name"
#}


output "asg_cpu_alarm_arns" {
  description = "ARNs of ASG CPU alarms"
  value       = aws_cloudwatch_metric_alarm.asg_cpu[*].arn
}

output "asg_more_than_desired_alarm_arns" {
  description = "ARNs of ASG MoreThanDesired alarms"
  value       = aws_cloudwatch_metric_alarm.asg_more_than_desired[*].arn
}

output "asg_less_than_desired_alarm_arns" {
  description = "ARNs of ASG LessThanDesired alarms"
  value       = aws_cloudwatch_metric_alarm.asg_less_than_desired[*].arn
}
