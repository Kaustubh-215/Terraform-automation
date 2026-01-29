variable "type" {
  description = "Alarm type: 'rds'"
  type        = string
}

variable "alarm_prefix" {
  description = "Alarm name prefix"
  type        = string
}

variable "rds_role" {
  description = "RDS role: WRITER or READER"
  type        = string
}

variable "rds_db_cluster_identifier" {
  description = "RDS DB cluster identifier"
  type        = string
}

# CPU
variable "rds_cpu_threshold" {
  description = "CPU utilization threshold"
  type        = number
}

variable "rds_cpu_alarm_config" {
  description = "CPU alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "rds_cpu_comparison_operator" {
  description = "Comparison operator for CPU alarm"
  type        = string
}

variable "rds_cpu_treat_missing_data" {
  description = "Treat missing data behavior for CPU alarm"
  type        = string
}

variable "rds_cpu_alarm_description" {
  description = "Description for CPU alarm"
  type        = string
}

variable "enable_rds_cpu_alarm" {
  description = "Enable CPU alarm"
  type        = bool
}

variable "rds_cpu_alarm_actions_enabled" {
  description = "Enable SNS actions for CPU alarm"
  type        = bool
}

# Connections
variable "rds_connection_threshold" {
  description = "DB connections threshold"
  type        = number
}

variable "rds_connection_alarm_config" {
  description = "DB connections alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "rds_connection_comparison_operator" {
  description = "Comparison operator for DB connections alarm"
  type        = string
}

variable "rds_connection_treat_missing_data" {
  description = "Treat missing data behavior for DB connections alarm"
  type        = string
}

variable "rds_connection_alarm_description" {
  description = "Description for DB connections alarm"
  type        = string
}

variable "enable_rds_connection_alarm" {
  description = "Enable DB connections alarm"
  type        = bool
}

variable "rds_connection_alarm_actions_enabled" {
  description = "Enable SNS actions for DB connections alarm"
  type        = bool
}

variable "alarm_actions" {
  description = "List of alarm action ARNs"
  type        = list(string)
}

variable "environment_name" {
  description = "Environment name prefix"
  type        = string
}

variable "tags" {
  description = "Additional tags to apply to alarms"
  type        = map(string)
  default     = {}
}
