# ASG variables

variable "type" {
  description = "Alarm type: 'asg_cpu', 'asg_desired_below', 'asg_desired_above'"
  type        = string
}

variable "alarm_prefix" {
  description = "Alarm name prefix (e.g., env-region-asgname)"
  type        = string
}

variable "asg_name" {
  description = "Auto Scaling Group name"
  type        = string
  default     = null
}

variable "asg_cpu_alarm_suffix" {
  description = "Suffix for ASG CPU alarm"
  type        = string
  default     = "-CPU"
}

variable "asg_desired_below_alarm_suffix" {
  description = "Suffix for ASG desired below alarm"
  type        = string
  default     = "-Less_than_desired_count"
}

variable "asg_desired_above_alarm_suffix" {
  description = "Suffix for ASG desired above alarm"
  type        = string
  default     = "-More_than_desired_count"
}


variable "asg_cpu_threshold" {
  description = "ASG CPU threshold"
  type        = number
  default     = null
}

variable "asg_cpu_alarm_config" {
  description = "ASG CPU alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = null
}

variable "asg_cpu_comparison_operator" {
  description = "ASG CPU comparison operator"
  type        = string
  default     = null
}

variable "asg_cpu_treat_missing_data" {
  description = "ASG CPU treat missing data"
  type        = string
  default     = null
}

variable "asg_desired_below_threshold" {
  description = "ASG Desired Below threshold"
  type        = number
  default     = null
}

variable "asg_desired_below_alarm_config" {
  description = "ASG Desired Below alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = null
}

variable "asg_desired_below_comparison_operator" {
  description = "ASG Desired Below comparison operator"
  type        = string
  default     = null
}

variable "asg_desired_below_treat_missing_data" {
  description = "ASG Desired Below treat missing data"
  type        = string
  default     = null
}

variable "asg_desired_above_threshold" {
  description = "ASG Desired Above threshold"
  type        = number
  default     = null
}

variable "asg_desired_above_alarm_config" {
  description = "ASG Desired Above alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = null
}

variable "asg_desired_above_comparison_operator" {
  description = "ASG Desired Above comparison operator"
  type        = string
  default     = null
}

variable "asg_desired_above_treat_missing_data" {
  description = "ASG Desired Above treat missing data"
  type        = string
  default     = null
}

variable "alarm_actions" {
  description = "List of alarm action ARNs"
  type        = list(string)
  default     = []
}
variable "asg_cpu_alarm_description" {
  type        = string
  default     = null
}

variable "asg_desired_below_alarm_description" {
  type        = string
  default     = null
}

variable "asg_desired_above_alarm_description" {
  type        = string
  default     = null
}
variable "enable_asg_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for this ASG"
  default     = true
}

variable "enable_asg_desired_below_alarm" {
  type        = bool
  description = "Enable desired below alarm for this ASG"
  default     = true
}

variable "enable_asg_desired_above_alarm" {
  type        = bool
  description = "Enable desired above alarm for this ASG"
  default     = true
}
variable "asg_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for ASG CPU alarm"
  default     = true
}

variable "asg_desired_below_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for ASG desired below alarm"
  default     = true
}

variable "asg_desired_above_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for ASG desired above alarm"
  default     = true
}
