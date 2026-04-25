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

variable "asg_name" {
  description = "Name of the Auto Scaling Group"
  type        = string
}


variable "alarm_name_cpu" {
  description = "CloudWatch alarm name for CPU utilization"
  type        = string
  default     = null
}

variable "alarm_name_more_than" {
  description = "CloudWatch alarm name for scale-out (greater than threshold)"
  type        = string
  default     = null
}

variable "alarm_name_less_than" {
  description = "CloudWatch alarm name for scale-in (less than threshold)"
  type        = string
  default     = null
}

############################################
# Alarm Configurations
############################################
variable "cpu_config" {
  description = "Configuration for CPU utilization alarm"
  type        = map(any)
  default     = {}
}

variable "more_than_config" {
  description = "Configuration for scale-out alarm (metric greater than threshold)"
  type        = map(any)
  default     = {}
}

variable "less_than_config" {
  description = "Configuration for scale-in alarm (metric less than threshold)"
  type        = map(any)
  default     = {}
}
