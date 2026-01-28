# Example for West_instance_01 Writer
#output "west_instance_01_writer_cpu_alarm_name" {
# value = module.west_instance_01_writer.rds_cpu_alarm_name
#}

#output "west_instance_01_writer_cpu_alarm_arn" {
# value = module.west_instance_01_writer.rds_cpu_alarm_arn
#}

#output "west_instance_01_writer_connection_alarm_name" {
# value = module.west_instance_01_writer.rds_connection_alarm_name
#}

#output "west_instance_01_writer_connection_alarm_arn" {
# value = module.west_instance_01_writer.rds_connection_alarm_arn
#}

# Example for West_instance_01 Reader
#output "west_instance_01_reader_cpu_alarm_name" {
# value = module.west_instance_01_reader.rds_cpu_alarm_name
#}

#output "west_instance_01_reader_cpu_alarm_arn" {
#  value = module.west_instance_01_reader.rds_cpu_alarm_arn
#}

#output "west_instance_01_reader_connection_alarm_name" {
#  value = module.west_instance_01_reader.rds_connection_alarm_name
#}

#output "west_instance_01_reader_connection_alarm_arn" {
#  value = module.west_instance_01_reader.rds_connection_alarm_arn
#}
########################################
# SQS Alarm Outputs
########################################

# Export all SQS math alarm names keyed by queue
output "sqs_math_alarm_names" {
  description = "Map of SQS math alarm names per queue"
  value       = { for k, m in module.sqs_alarms : k => m.sqs_math_alarm_name }
}

# Export all SQS math alarm ARNs keyed by queue
output "sqs_math_alarm_arns" {
  description = "Map of SQS math alarm ARNs per queue"
  value       = { for k, m in module.sqs_alarms : k => m.sqs_math_alarm_arn }
}
