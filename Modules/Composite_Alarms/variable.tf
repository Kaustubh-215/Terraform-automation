variable "enabled" {
  description = "Enable or disable this composite alarm resource"
  type        = bool
}

variable "composite_alarm_name" {
  description = "Name of the CloudWatch composite alarm"
  type        = string
}

variable "composite_alarm_description" {
  description = "Detailed description of the composite alarm's purpose"
  type        = string
}

variable "composite_alarm_actions_enabled" {
  description = "Whether alarm actions (SNS, etc.) should be triggered when the alarm state changes"
  type        = bool
}

variable "composite_alarm_rule" {
  description = "Logical expression combining multiple metric alarms (e.g., AND/OR logic)"
  type        = string
}

variable "alarm_actions" {
  description = "List of SNS topic ARNs to notify when the composite alarm is triggered"
  type        = list(string)
}
