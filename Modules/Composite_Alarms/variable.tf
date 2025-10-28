variable "create_composite_alarm" {
  description = "Whether to create this composite alarm"
  type        = bool
  default     = true
}

variable "composite_alarm_name" {
  description = "Name of the composite alarm"
  type        = string
}

variable "composite_alarm_description" {
  description = "Description of the composite alarm"
  type        = string
  default     = ""
}

variable "composite_alarm_rule" {
  description = "Composite alarm rule combining metric alarms"
  type        = string
}

variable "alarm_actions" {
  description = "List of ARNs to notify when composite alarm triggers"
  type        = list(string)
  default     = []
}
variable "composite_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for this composite alarm"
  default     = true
}
