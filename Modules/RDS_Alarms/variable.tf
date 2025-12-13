variable "type" {
  description = "Alarm type: 'rds', 'sqs', 'asg_cpu', 'asg_desired_below', 'asg_desired_above'"
  type        = string
}

variable "alarm_prefix" {
  description = "Alarm name prefix"
  type        = string
}

variable "rds_cpu_alarm_suffix" {
  description = "Suffix for RDS CPU alarm"
  type        = string
  default     = "-CPU"
}

variable "rds_connection_alarm_suffix" {
  description = "Suffix for RDS DB connections alarm"
  type        = string
  default     = "-DB-Connections"
}


# RDS variables
variable "rds_role" {
  description = "RDS role: WRITER or READER"
  type        = string
  default     = null
}

variable "rds_db_cluster_identifier" {
  description = "RDS DB cluster identifier"
  type        = string
  default     = null
}

variable "rds_cpu_threshold" {
  description = "RDS CPU threshold"
  type        = number
  default     = null
}

variable "rds_connection_threshold" {
  description = "RDS Connection threshold"
  type        = number
  default     = null
}

variable "rds_cpu_alarm_config" {
  description = "RDS CPU alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = null
}

variable "rds_connection_alarm_config" {
  description = "RDS Connection alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = null
}

variable "rds_cpu_comparison_operator" {
  description = "RDS CPU comparison operator"
  type        = string
  default     = null
}

variable "rds_connection_comparison_operator" {
  description = "RDS Connection comparison operator"
  type        = string
  default     = null
}

variable "rds_cpu_treat_missing_data" {
  description = "RDS CPU treat missing data"
  type        = string
  default     = null
}

variable "rds_connection_treat_missing_data" {
  description = "RDS Connection treat missing data"
  type        = string
  default     = null
}

variable "alarm_actions" {
  description = "List of alarm action ARNs"
  type        = list(string)
  default     = []
}
variable "rds_cpu_alarm_description" {
  type        = string
  default     = null
}

variable "rds_connection_alarm_description" {
  type        = string
  default     = null
}
variable "enable_rds_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for this RDS instance"
  default     = true
}

variable "enable_rds_connection_alarm" {
  type        = bool
  description = "Enable DB connection alarm for this RDS instance"
  default     = true
}
variable "rds_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for RDS CPU alarm"
  default     = true
}

variable "rds_connection_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for RDS DB connection alarm"
  default     = true
}
