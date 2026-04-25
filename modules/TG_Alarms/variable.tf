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

variable "tg_name" {
  description = "Name of the Target Group"
  type        = string
}

variable "alarm_name_unhealthy" {
  description = "CloudWatch alarm name for unhealthy hosts"
  type        = string
  default     = null
}

variable "alarm_name_response_time" {
  description = "CloudWatch alarm name for response time"
  type        = string
  default     = null
}

############################################
# Alarm Configurations
############################################
variable "unhealthy_config" {
  description = "Configuration for unhealthy hosts alarm"
  type        = map(any)
  default     = {}
}

variable "response_time_config" {
  description = "Configuration for response time alarm"
  type        = map(any)
  default     = {}
}
