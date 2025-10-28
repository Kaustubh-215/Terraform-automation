variable "region" {
  description = "AWS region"
  type        = string
}

variable "aws_profile" {
  description = "AWS CLI profile"
  type        = string
  default     = null
}

variable "env_name" {
  description = "Environment name prefix"
  type        = string
}

# RDS Writer Vars
variable "instance_01_writer_cpu_threshold" {
  type = number
}

variable "instance_01_writer_connection_threshold" {
  type = number
}

variable "instance_01_writer_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "instance_01_writer_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "instance_01_writer_cpu_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "instance_01_writer_connection_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "instance_01_writer_cpu_treat_missing_data" {
  type    = string
  default = "missing"
}

variable "instance_01_writer_connection_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

# RDS Reader Vars
variable "instance_01_reader_cpu_threshold" {
  type = number
}

variable "instance_01_reader_connection_threshold" {
  type = number
}

variable "instance_01_reader_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "instance_01_reader_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "instance_01_reader_cpu_comparison_operator" {
  type    = string
  default = "GreaterThanThreshold"
}

variable "instance_01_reader_connection_comparison_operator" {
  type    = string
  default = "GreaterThanThreshold"
}

variable "instance_01_reader_cpu_treat_missing_data" {
  type    = string
  default = "missing"
}

variable "instance_01_reader_connection_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

# SQS push-down-to-slave Vars
variable "sqs_push_down_to_slave_visible_threshold" {
  type = number
}

variable "sqs_push_down_to_slave_oldest_message_age_threshold" {
  type = number
}

variable "sqs_push_down_to_slave_deleted_messages_threshold" {
  type = number
}

variable "sqs_push_down_to_slave_visible_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_push_down_to_slave_oldest_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_push_down_to_slave_deleted_messages_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}


variable "sqs_push_down_to_slave_visible_comparison_operator" {
  type    = string
  default = "GreaterThanThreshold"
}

variable "sqs_push_down_to_slave_oldest_message_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "sqs_push_down_to_slave_deleted_messages_comparison_operator" {
  type    = string
  default = "LowerThanThreshold"
}

variable "sqs_push_down_to_slave_visible_treat_missing_data" {
  type    = string
  default = "breaching"
}

variable "sqs_push_down_to_slave_oldest_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

variable "sqs_push_down_to_slave_deleted_messages_treat_missing_data" {
  type    = string
  default = "missing"
}

# SQS night-audit Vars
variable "sqs_night_audit_visible_threshold" {
  type = number
}

variable "sqs_night_audit_oldest_message_age_threshold" {
  type = number
}

variable "sqs_night_audit_deleted_messages_threshold" {
  type = number
}

variable "sqs_night_audit_visible_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_night_audit_oldest_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_night_audit_deleted_messages_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_night_audit_visible_comparison_operator" {
  type    = string
  default = "GreaterThanThreshold"
}

variable "sqs_night_audit_oldest_message_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "sqs_night_audit_deleted_messages_comparison_operator" {
  type    = string
  default = "LowerThanThreshold"
}

variable "sqs_night_audit_visible_treat_missing_data" {
  type    = string
  default = "missing"
}

variable "sqs_night_audit_oldest_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

variable "sqs_night_audit_deleted_messages_treat_missing_data" {
  type    = string
  default = "missing"
}


# SQS hk-sqs-rate-calendar-worker Vars

variable "sqs_rate_calendar_worker_0783_visible_threshold" {
  type = number
}

variable "sqs_rate_calendar_worker_0783_oldest_message_age_threshold" {
  type = number
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_threshold" {
  type = number
}

variable "sqs_rate_calendar_worker_0783_visible_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_rate_calendar_worker_0783_oldest_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_rate_calendar_worker_0783_visible_comparison_operator" {
  type = string
}

variable "sqs_rate_calendar_worker_0783_oldest_message_comparison_operator" {
  type = string
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_comparison_operator" {
  type = string
}

variable "sqs_rate_calendar_worker_0783_visible_treat_missing_data" {
  type = string
}

variable "sqs_rate_calendar_worker_0783_oldest_treat_missing_data" {
  type = string
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_treat_missing_data" {
  type = string
}


variable "sqs_rate_calendar_worker_0784_visible_threshold" {
  type = number
}

variable "sqs_rate_calendar_worker_0784_oldest_message_age_threshold" {
  type = number
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_threshold" {
  type = number
}

variable "sqs_rate_calendar_worker_0784_visible_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_rate_calendar_worker_0784_oldest_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "sqs_rate_calendar_worker_0784_visible_comparison_operator" {
  type = string
}

variable "sqs_rate_calendar_worker_0784_oldest_message_comparison_operator" {
  type = string
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_comparison_operator" {
  type = string
}

variable "sqs_rate_calendar_worker_0784_visible_treat_missing_data" {
  type = string
}

variable "sqs_rate_calendar_worker_0784_oldest_treat_missing_data" {
  type = string
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_treat_missing_data" {
  type = string
}


# Unit for CloudWatch metrics (only used for hk-sqs-rate-calendar-worker queues)
variable "unit" {
  description = "Unit for CloudWatch metrics used in SQS alarms"
  type        = string
  default     = "Count"
}



### Composite Alarm ###


variable "enable_sqs_rate_calendar_worker_composite_alarm" {
  type        = bool
  description = "Enable composite alarm for SQS rate-calendar-worker batch"
  default     = true
}

variable "sqs_rate_calendar_worker_composite_alarm_name" {
  type        = string
  description = "Name of the composite alarm for SQS rate-calendar-worker batch"
}

variable "sqs_rate_calendar_worker_composite_alarm_description" {
  type        = string
  description = "Description of the composite alarm for SQS rate-calendar-worker batch"
}

#variable "sqs_rate_calendar_worker_composite_alarm_rule" {
# type        = string
# description = "Alarm rule expression for SQS rate-calendar-worker composite alarm"
#}
variable "sqs_rate_calendar_worker_composite_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for SQS rate-calendar-worker composite alarm"
}



# ASG Vars


variable "asg_cpu_threshold" {
  description = "ASG CPU threshold"
  type        = number
}

variable "asg_cpu_alarm_config" {
  description = "ASG CPU alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "asg_cpu_comparison_operator" {
  description = "ASG CPU comparison operator"
  type        = string
  default     = "GreaterThanThreshold"
}

variable "asg_cpu_treat_missing_data" {
  description = "ASG CPU treat missing data"
  type        = string
  default     = "missing"
}

variable "asg_desired_below_threshold" {
  description = "ASG Desired Below threshold"
  type        = number
}

variable "asg_desired_below_alarm_config" {
  description = "ASG Desired Below alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "asg_desired_below_comparison_operator" {
  description = "ASG Desired Below comparison operator"
  type        = string
  default     = "LessThanThreshold"
}

variable "asg_desired_below_treat_missing_data" {
  description = "ASG Desired Below treat missing data"
  type        = string
  default     = "missing"
}

variable "asg_desired_above_threshold" {
  description = "ASG Desired Above threshold"
  type        = number
}

variable "asg_desired_above_alarm_config" {
  description = "ASG Desired Above alarm config"
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
}

variable "asg_desired_above_comparison_operator" {
  description = "ASG Desired Above comparison operator"
  type        = string
  default     = "GreaterThanThreshold"
}

variable "asg_desired_above_treat_missing_data" {
  description = "ASG Desired Above treat missing data"
  type        = string
  default     = "missing"
}

variable "asg_alarm_actions" {
  description = "List of ASG alarm action ARNs"
  type        = list(string)
  default     = []
}

variable "rds_alarm_actions" {
  type    = list(string)
  default = []
}
variable "sqs_alarm_actions" {
  type    = list(string)
  default = []
}
# RDS Writer
variable "rds_cpu_alarm_description" {
  type        = string
  description = "Description for RDS Writer CPU alarm"
}

variable "rds_connection_alarm_description" {
  type        = string
  description = "Description for RDS Writer DB Connection alarm"
}

# RDS Reader
variable "rds_reader_cpu_alarm_description" {
  type        = string
  description = "Description for RDS Reader CPU alarm"
}

variable "rds_reader_connection_alarm_description" {
  type        = string
  description = "Description for RDS Reader DB Connection alarm"
}


# SQS

variable "sqs_visible_messages_alarm_description" {
  type        = string
  description = "Generic description for SQS visible messages alarm"
  default     = null
}

variable "sqs_oldest_messages_alarm_description" {
  type        = string
  description = "Generic description for SQS oldest message age alarm"
  default     = null
}

variable "sqs_deleted_messages_alarm_description" {
  type        = string
  description = "Description for SQS deleted messages alarm"
  default     = null
}

# SQS Push Down to slave Descriptions

variable "sqs_push_down_to_slave_visible_messages_alarm_description" {
  type        = string
  description = "Description for SQS visible messages alarm"
  default     = null
}

variable "sqs_push_down_to_slave_oldest_messages_alarm_description" {
  type        = string
  description = "Description for SQS oldest message age alarm"
  default     = null
}

variable "sqs_push_down_to_slave_deleted_messages_alarm_description" {
  type        = string
  description = "Description for SQS deleted messages alarm"
  default     = null
}

# SQS Night Audit Alarm Descriptions
variable "sqs_night_audit_visible_messages_alarm_description" {
  type        = string
  description = "Description for visible messages alarm for night-audit queue"
  default     = null
}

variable "sqs_night_audit_oldest_messages_alarm_description" {
  type        = string
  description = "Description for oldest message age alarm for night-audit queue"
  default     = null
}

variable "sqs_night_audit_deleted_messages_alarm_description" {
  type        = string
  description = "Description for deleted messages alarm for night-audit queue"
  default     = null
}


# SQS Calendar Worker 0783 Alarm Descriptions
variable "sqs_rate_calendar_worker_0783_visible_messages_alarm_description" {
  type        = string
  description = "Description for visible messages alarm for calendar-worker-0783"
  default     = null
}

variable "sqs_rate_calendar_worker_0783_oldest_messages_alarm_description" {
  type        = string
  description = "Description for oldest message age alarm for calendar-worker-0783"
  default     = null
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_alarm_description" {
  type        = string
  description = "Description for deleted messages alarm for calendar-worker-0783"
  default     = null
}


# SQS Calendar Worker 0784 Alarm Descriptions
variable "sqs_rate_calendar_worker_0784_visible_messages_alarm_description" {
  type        = string
  description = "Description for visible messages alarm for calendar-worker-0784"
  default     = null
}

variable "sqs_rate_calendar_worker_0784_oldest_messages_alarm_description" {
  type        = string
  description = "Description for oldest message age alarm for calendar-worker-0784"
  default     = null
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_alarm_description" {
  type        = string
  description = "Description for deleted messages alarm for calendar-worker-0784"
  default     = null
}

# ASG
variable "asg_cpu_alarm_description" {
  type        = string
  description = "Description for ASG CPU alarm"
  default     = null
}

variable "asg_desired_below_alarm_description" {
  type        = string
  description = "Description for ASG Desired Below alarm"
  default     = null
}

variable "asg_desired_above_alarm_description" {
  type        = string
  description = "Description for ASG Desired Above alarm"
  default     = null
}

# RDS Actions

# RDS Writer
variable "enable_instance_01_rds_writer_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for instance_01 RDS Writer"
  default     = true
}
variable "enable_instance_01_rds_writer_connection_alarm" {
  type        = bool
  description = "Enable DB connection alarm for instance_01 RDS Writer"
  default     = true
}
variable "instance_01_rds_writer_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for instance-01 Writer CPU alarm"
}
variable "instance_01_rds_writer_connection_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for instance-01 Writer DB connection alarm"
}


# RDS Reader
variable "enable_instance_01_rds_reader_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for instance_01 RDS Reader"
  default     = true
}
variable "enable_instance_01_rds_reader_connection_alarm" {
  type        = bool
  description = "Enable DB connection alarm for instance_01 RDS Reader"
  default     = true
}
variable "instance_01_rds_reader_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for instance-01 Reader CPU alarm"
}

variable "instance_01_rds_reader_connection_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for instance-01 Reader DB connection alarm"
}


# SQS Push Down to Slave
variable "enable_sqs_push_down_to_slave_visible_messages_alarm" {
  type        = bool
  description = "Enable visible messages alarm for push-down-to-slave queue"
  default     = true
}
variable "enable_sqs_push_down_to_slave_oldest_messages_alarm" {
  type        = bool
  description = "Enable oldest message age alarm for push-down-to-slave queue"
  default     = true
}
variable "enable_sqs_push_down_to_slave_deleted_messages_alarm" {
  type        = bool
  description = "Enable deleted messages alarm for push-down-to-slave queue"
  default     = true
}
variable "sqs_push_down_to_slave_visible_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for visible messages alarm"
}

variable "sqs_push_down_to_slave_oldest_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for oldest message age alarm"
}

variable "sqs_push_down_to_slave_deleted_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for deleted messages alarm"
}


# SQS Night Audit
variable "enable_sqs_night_audit_visible_messages_alarm" {
  type        = bool
  description = "Enable visible messages alarm for night-audit queue"
  default     = true
}
variable "enable_sqs_night_audit_oldest_messages_alarm" {
  type        = bool
  description = "Enable oldest message age alarm for night-audit queue"
  default     = true
}
variable "enable_sqs_night_audit_deleted_messages_alarm" {
  type        = bool
  description = "Enable deleted messages alarm for night-audit queue"
  default     = true
}
variable "sqs_night_audit_visible_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for visible messages alarm"
}

variable "sqs_night_audit_oldest_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for oldest message age alarm"
}

variable "sqs_night_audit_deleted_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for deleted messages alarm"
}

# SQS Calendar Worker 0783
variable "enable_sqs_rate_calendar_worker_0783_visible_messages_alarm" {
  type        = bool
  description = "Enable visible messages alarm for calendar-worker-0783"
  default     = true
}
variable "enable_sqs_rate_calendar_worker_0783_oldest_messages_alarm" {
  type        = bool
  description = "Enable oldest message age alarm for calendar-worker-0783"
  default     = true
}
variable "enable_sqs_rate_calendar_worker_0783_deleted_messages_alarm" {
  type        = bool
  description = "Enable deleted messages alarm for calendar-worker-0783"
  default     = true
}
variable "sqs_rate_calendar_worker_0783_visible_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for visible messages alarm"
}

variable "sqs_rate_calendar_worker_0783_oldest_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for oldest message age alarm"
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for deleted messages alarm"
}

# SQS Calendar Worker 0784
variable "enable_sqs_rate_calendar_worker_0784_visible_messages_alarm" {
  type        = bool
  description = "Enable visible messages alarm for calendar-worker-0784"
  default     = true
}
variable "enable_sqs_rate_calendar_worker_0784_oldest_messages_alarm" {
  type        = bool
  description = "Enable oldest message age alarm for calendar-worker-0784"
  default     = true
}
variable "enable_sqs_rate_calendar_worker_0784_deleted_messages_alarm" {
  type        = bool
  description = "Enable deleted messages alarm for calendar-worker-0784"
  default     = true
}
variable "sqs_rate_calendar_worker_0784_visible_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for visible messages alarm"
}

variable "sqs_rate_calendar_worker_0784_oldest_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for oldest message age alarm"
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for deleted messages alarm"
}

# ASG v4-reports
variable "enable_asg_v4_reports_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for ASG v4-reports"
  default     = true
}
variable "enable_asg_v4_reports_desired_below_alarm" {
  type        = bool
  description = "Enable desired below alarm for ASG v4-reports"
  default     = true
}
variable "enable_asg_v4_reports_desired_above_alarm" {
  type        = bool
  description = "Enable desired above alarm for ASG v4-reports"
  default     = true
}
variable "asg_v4_reports_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for ASG v4-reports CPU alarm"
}

variable "asg_v4_reports_desired_below_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for ASG v4-reports desired below alarm"
}

variable "asg_v4_reports_desired_above_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for ASG v4-reports desired above alarm"
}


