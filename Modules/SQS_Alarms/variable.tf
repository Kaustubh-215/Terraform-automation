variable "queue_config" {
  description = "Math expression alarm configuration for a queue"
  type = object({
    queue_name   = string
    alarm_prefix = string

    math = object({
      enabled     = bool
      expression  = string
      label       = string
      description = string

      # Each metric (m1, m2, …) has its own stat/period
      metrics = map(object({
        id        = string
        metric    = string
        namespace = string
        stat      = string
        period    = number
      }))

      config = object({
        period              = number
        evaluation_periods  = number
        datapoints_to_alarm = number
        comparison_operator = string
        threshold           = number
        treat_missing_data  = string
        actions_enabled     = bool
      })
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
