variable "instance_config" {
  description = "RDS cluster configuration (writer + reader)"
  type = object({
    writer = object({
      rds_role                  = string
      rds_db_cluster_identifier = string
      rds_cpu_threshold         = number
      rds_cpu_alarm_config = object({
        period              = number
        evaluation_periods  = number
        datapoints_to_alarm = number
        statistic           = string
      })
      rds_cpu_treat_missing_data    = string
      rds_cpu_comparison_operator   = string
      rds_cpu_alarm_description     = string
      enable_rds_cpu_alarm          = bool
      rds_cpu_alarm_actions_enabled = bool

      rds_connection_threshold = number
      rds_connection_alarm_config = object({
        period              = number
        evaluation_periods  = number
        datapoints_to_alarm = number
        statistic           = string
      })
      rds_connection_treat_missing_data    = string
      rds_connection_comparison_operator   = string
      rds_connection_alarm_description     = string
      enable_rds_connection_alarm          = bool
      rds_connection_alarm_actions_enabled = bool
    })

    reader = object({
      rds_role                  = string
      rds_db_cluster_identifier = string
      rds_cpu_threshold         = number
      rds_cpu_alarm_config = object({
        period              = number
        evaluation_periods  = number
        datapoints_to_alarm = number
        statistic           = string
      })
      rds_cpu_treat_missing_data    = string
      rds_cpu_comparison_operator   = string
      rds_cpu_alarm_description     = string
      enable_rds_cpu_alarm          = bool
      rds_cpu_alarm_actions_enabled = bool

      rds_connection_threshold = number
      rds_connection_alarm_config = object({
        period              = number
        evaluation_periods  = number
        datapoints_to_alarm = number
        statistic           = string
      })
      rds_connection_treat_missing_data    = string
      rds_connection_comparison_operator   = string
      rds_connection_alarm_description     = string
      enable_rds_connection_alarm          = bool
      rds_connection_alarm_actions_enabled = bool
    })
  })
}

variable "environment_name" {
  type        = string
  description = "Environment name prefix"
}

variable "alarm_actions" {
  type        = list(string)
  description = "List of alarm action ARNs"
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply to alarms"
  default     = {}
}
