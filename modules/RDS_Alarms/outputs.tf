# Outputs per RDS instance
############################################

#output "rds_cpu_alarm_name" {
#  value = try(aws_cloudwatch_metric_alarm.cpu[0].alarm_name, null)
#}

#output "rds_connections_alarm_name" {
#  value = try(aws_cloudwatch_metric_alarm.db_connections[0].alarm_name, null)
#}

#output "rds_math_alarm_name" {
#  value = try(aws_cloudwatch_metric_alarm.math[0].alarm_name, null)
#}


#output "rds_cpu_alarm_name" {
 # value = aws_cloudwatch_metric_alarm.cpu.alarm_name
#}

#output "rds_connections_alarm_name" {
#  value = aws_cloudwatch_metric_alarm.db_connections.alarm_name
#}



##############################################
# RDS Alarms module outputs
##############################################

output "rds_cpu_alarm_name" {
  value = aws_cloudwatch_metric_alarm.cpu[*].alarm_name
}

output "rds_connections_alarm_name" {
  value = aws_cloudwatch_metric_alarm.db_connections[*].alarm_name
}
