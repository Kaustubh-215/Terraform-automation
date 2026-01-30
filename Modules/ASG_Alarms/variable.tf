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

variable "asg_config" {
  description = "ASG alarm configuration"
  type = object({
    asg_name = string

    cpu_threshold = number
    cpu_alarm_config = object({
      period              = number
      evaluation_periods  = number
      datapoints_to_alarm = number
      statistic           = string
    })
    cpu_comparison_operator   = string
    cpu_treat_missing_data    = string
    cpu_alarm_description     = string
    enable_cpu_alarm          = bool
    cpu_alarm_actions_enabled = bool

    more_than_desired_threshold = number
    more_than_desired_alarm_config = object({
      period              = number
      evaluation_periods  = number
      datapoints_to_alarm = number
      statistic           = string
    })
    more_than_desired_comparison_operator   = string
    more_than_desired_treat_missing_data    = string
    more_than_desired_alarm_description     = string
    enable_more_than_desired_alarm          = bool
    more_than_desired_alarm_actions_enabled = bool

    less_than_desired_threshold = number
    less_than_desired_alarm_config = object({
      period              = number
      evaluation_periods  = number
      datapoints_to_alarm = number
      statistic           = string
    })
    less_than_desired_comparison_operator   = string
    less_than_desired_treat_missing_data    = string
    less_than_desired_alarm_description     = string
    enable_less_than_desired_alarm          = bool
    less_than_desired_alarm_actions_enabled = bool
  })
}
