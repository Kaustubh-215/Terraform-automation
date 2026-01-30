variable "environment_name" {
  type        = string
  description = "Environment name prefix"
}

variable "aws_profile" {
  type        = string
  description = "AWS CLI profile to use"
}

variable "region" {
  type        = string
  description = "AWS region to deploy resources"
}

variable "sqs_alarm_actions" {
  type        = list(string)
  description = "List of alarm action ARNs"
  default     = []
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply to alarms"
  default     = {}
}


variable "rds_alarm_actions" {
  description = "List of alarm action ARNs"
  type        = list(string)
  default     = []
}


variable "asg_alarm_actions" {
  description = "List of alarm action ARNs"
  type        = list(string)
  default     = []
}

variable "rds_clusters" {
  description = "All RDS cluster configs for west region"
  type = map(object({
    writer = object({
      rds_role                  = string
      rds_db_cluster_identifier = string
      rds_cpu_threshold         = number
      rds_cpu_alarm_config = object({
        period              = number
        evaluation_periods  = number
        datapoints_to_alarm = number
        statistic           = string
      })
      rds_cpu_treat_missing_data    = string
      rds_cpu_comparison_operator   = string
      rds_cpu_alarm_description     = string
      enable_rds_cpu_alarm          = bool
      rds_cpu_alarm_actions_enabled = bool

      rds_connection_threshold = number
      rds_connection_alarm_config = object({
        period              = number
        evaluation_periods  = number
        datapoints_to_alarm = number
        statistic           = string
      })
      rds_connection_treat_missing_data    = string
      rds_connection_comparison_operator   = string
      rds_connection_alarm_description     = string
      enable_rds_connection_alarm          = bool
      rds_connection_alarm_actions_enabled = bool
    })

    reader = object({
      rds_role                  = string
      rds_db_cluster_identifier = string
      rds_cpu_threshold         = number
      rds_cpu_alarm_config = object({
        period              = number
        evaluation_periods  = number
        datapoints_to_alarm = number
        statistic           = string
      })
      rds_cpu_treat_missing_data    = string
      rds_cpu_comparison_operator   = string
      rds_cpu_alarm_description     = string
      enable_rds_cpu_alarm          = bool
      rds_cpu_alarm_actions_enabled = bool

      rds_connection_threshold = number
      rds_connection_alarm_config = object({
        period              = number
        evaluation_periods  = number
        datapoints_to_alarm = number
        statistic           = string
      })
      rds_connection_treat_missing_data    = string
      rds_connection_comparison_operator   = string
      rds_connection_alarm_description     = string
      enable_rds_connection_alarm          = bool
      rds_connection_alarm_actions_enabled = bool
    })
  }))
}



variable "sqs_queues" {
  description = "Map of SQS queue math alarm configs"
  type = map(object({
    queue_name   = string
    alarm_prefix = string

    math = object({
      enabled     = bool
      expression  = string
      label       = string
      description = string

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
  }))
}



variable "asg_groups" {
  description = "Map of ASG configs"
  type = map(object({
    asg_name = string

    cpu_threshold = number
    cpu_alarm_config = object({
      period              = number
      evaluation_periods  = number
      datapoints_to_alarm = number
      statistic           = string
    })
    cpu_comparison_operator   = string
    cpu_treat_missing_data    = string
    cpu_alarm_description     = string
    enable_cpu_alarm          = bool
    cpu_alarm_actions_enabled = bool

    more_than_desired_threshold = number
    more_than_desired_alarm_config = object({
      period              = number
      evaluation_periods  = number
      datapoints_to_alarm = number
      statistic           = string
    })
    more_than_desired_comparison_operator   = string
    more_than_desired_treat_missing_data    = string
    more_than_desired_alarm_description     = string
    enable_more_than_desired_alarm          = bool
    more_than_desired_alarm_actions_enabled = bool

    less_than_desired_threshold = number
    less_than_desired_alarm_config = object({
      period              = number
      evaluation_periods  = number
      datapoints_to_alarm = number
      statistic           = string
    })
    less_than_desired_comparison_operator   = string
    less_than_desired_treat_missing_data    = string
    less_than_desired_alarm_description     = string
    enable_less_than_desired_alarm          = bool
    less_than_desired_alarm_actions_enabled = bool
  }))
}
