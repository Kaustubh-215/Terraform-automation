variable "queue_name" {
  type        = string
  description = "Name of the SQS queue"
}

variable "alarm_name_visible" {
  type        = string
  description = "Alarm name for visible messages"
}

variable "alarm_name_deleted" {
  type        = string
  description = "Alarm name for deleted messages"
}

variable "alarm_name_oldest" {
  type        = string
  description = "Alarm name for oldest message age"
}

variable "alarm_name_math" {
  type        = string
  description = "Alarm name for math expression"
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
}


variable "visible_config" {
  type = object({
    enabled             = bool
    metric              = optional(string)
    namespace           = optional(string)
    threshold           = optional(number)
    period              = optional(number)
    evaluation_periods  = optional(number)
    datapoints_to_alarm = optional(number)
    statistic           = optional(string)
    comparison_operator = optional(string)
    treat_missing_data  = optional(string)
    actions_enabled     = optional(bool)
    description         = optional(string)
  })
}

variable "deleted_config" {
  type = object({
    enabled             = bool
    metric              = optional(string)
    namespace           = optional(string)
    threshold           = optional(number)
    period              = optional(number)
    evaluation_periods  = optional(number)
    datapoints_to_alarm = optional(number)
    statistic           = optional(string)
    comparison_operator = optional(string)
    treat_missing_data  = optional(string)
    actions_enabled     = optional(bool)
    description         = optional(string)
  })
}

variable "oldest_config" {
  type = object({
    enabled             = bool
    metric              = optional(string)
    namespace           = optional(string)
    threshold           = optional(number)
    period              = optional(number)
    evaluation_periods  = optional(number)
    datapoints_to_alarm = optional(number)
    statistic           = optional(string)
    comparison_operator = optional(string)
    treat_missing_data  = optional(string)
    actions_enabled     = optional(bool)
    description         = optional(string)
  })
}

variable "math_config" {
  type = object({
    enabled     = bool
    expression  = optional(string)
    label       = optional(string)
    description = optional(string)
    metrics     = optional(map(object({
      id        = string
      metric    = string
      namespace = string
      stat      = string
      period    = number
    })))
    config      = optional(object({
      period              = number
      evaluation_periods  = number
      datapoints_to_alarm = number
      comparison_operator = string
      threshold           = number
      treat_missing_data  = string
      actions_enabled     = bool
    }))
  })
}
