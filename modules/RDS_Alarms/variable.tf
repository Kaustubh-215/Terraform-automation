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

variable "db_cluster_identifier" {
  type        = string
  description = "RDS DBClusterIdentifier"
}

variable "role" {
  type        = string
  description = "Role of the instance (WRITER/READER)"
}


variable "instance_id" {
  type        = string
  description = "Identifier of the RDS instance"
}

variable "alarm_name_cpu" {
  type        = string
  description = "Alarm name for CPU utilization"
}

variable "alarm_name_connections" {
  type        = string
  description = "Alarm name for DB connections"
}


variable "cpu_config" {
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

variable "db_connections_config" {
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
