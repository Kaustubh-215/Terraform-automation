# SQS variables
variable "queue_name" {
  description = "SQS queue name"
  type        = string
  default     = null
}

variable "visible_threshold" {
  description = "SQS visible messages threshold"
  type        = number
  default     = null
}

variable "oldest_message_age_threshold" {
  description = "SQS oldest message age threshold"
  type        = number
  default     = null
}

variable "deleted_messages_threshold" {
  description = "Threshold for NumberOfMessagesDeleted alarm"
  type        = number
  default     = null
}

variable "sqs_visible_alarm_suffix" {
  description = "Suffix for visible messages alarm"
  type        = string
  default     = "-Queue-Visible-Messages"
}

variable "sqs_oldest_alarm_suffix" {
  description = "Suffix for oldest message age alarm"
  type        = string
  default     = "-Queue-Oldest-Message"
}

variable "sqs_deleted_alarm_suffix" {
  description = "Suffix for deleted messages alarm"
  type        = string
  default     = "-Queue-00-Deletion-Rate"
}


variable "sqs_visible_alarm_config" {
  description = "SQS visible alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = null
}

variable "sqs_oldest_alarm_config" {
  description = "SQS oldest message alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = null
}

variable "sqs_deleted_messages_alarm_config" {
  description = "Alarm config for NumberOfMessagesDeleted"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = null
}

variable "sqs_visible_comparison_operator" {
  description = "SQS visible messages comparison operator"
  type        = string
  default     = null
}

variable "sqs_oldest_message_comparison_operator" {
  description = "SQS oldest message comparison operator"
  type        = string
  default     = null
}

variable "sqs_deleted_comparison_operator" {
  description = "Comparison operator for NumberOfMessagesDeleted alarm"
  type        = string
  default     = null
}

variable "sqs_deleted_treat_missing_data" {
  description = "Treat missing data for NumberOfMessagesDeleted alarm"
  type        = string
  default     = null
}

variable "sqs_visible_treat_missing_data" {
  description = "SQS visible treat missing data"
  type        = string
  default     = null
}

variable "sqs_oldest_treat_missing_data" {
  description = "SQS oldest treat missing data"
  type        = string
  default     = null
}

variable "alarm_actions" {
  description = "List of alarm action ARNs"
  type        = list(string)
  default     = []
}

variable "type" {
  description = "Alarm type"
  type        = string
  default     = null
}

variable "alarm_prefix" {
  description = "Alarm name prefix"
  type        = string
  default     = null
}

variable "unit" {
  description = "Unit for CloudWatch metrics"
  type        = string
  default     = "Count"
}

variable "sqs_visible_messages_alarm_description" {
  type        = string
  default     = null
}

variable "sqs_oldest_messages_alarm_description" {
  type        = string
  default     = null
}

variable "sqs_deleted_messages_alarm_description" {
  type        = string
  default     = null
}
variable "enable_sqs_visible_messages_alarm" {
  type        = bool
  description = "Enable visible messages alarm"
  default     = true
}

variable "enable_sqs_oldest_messages_alarm" {
  type        = bool
  description = "Enable oldest message age alarm"
  default     = true
}

variable "enable_sqs_deleted_messages_alarm" {
  type        = bool
  description = "Enable deleted messages alarm"
  default     = true
}
variable "sqs_visible_messages_alarm_actions_enabled" {
  type = bool
}

variable "sqs_oldest_messages_alarm_actions_enabled" {
  type = bool
}

variable "sqs_deleted_messages_alarm_actions_enabled" {
  type = bool
}
