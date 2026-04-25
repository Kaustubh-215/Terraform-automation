variable "environment_name" {
  type        = string
  description = "Environment name prefix"
}

variable "region" {
  type        = string
  description = "AWS region to deploy resources"
}

variable "aws_profile" {
  type        = string
  description = "AWS CLI profile to use"
  default     = "default"
}

variable "sqs_alarm_actions" {
  type        = list(string)
  description = "List of alarm action ARNs"
  default     = []
}

variable "rds_alarm_actions" {
  type        = list(string)
  description = "List of alarm action ARNs for RDS alarms"
  default     = []
}

variable "asg_alarm_actions" {
  description = "List of ARNs for actions to trigger when ASG alarms fire"
  type        = list(string)
  default     = []
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply to alarms"
  default     = {}
}

# Queues that use common config
variable "common_sqs_queue_names" {
  type        = list(string)
  description = "List of queue names that use common alarm config"
}

#variable "region_alias" {
# type = map(string)
# default = {
#   "us-west-2"      = "uwe2"
#  "us-east-1"      = "usea1"
#  "us-east-2"      = "usea2"
#  "ap-southeast-1" = "apse1"
#  "eu-central-1"   = "euce1"
#}
#}


variable "common_sqs_math_config" {
  description = "Common math alarm config"
  type = object({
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
}

variable "common_sqs_metric_config" {
  description = "Common metric alarm configs"
  type = object({
    visible = object({
      enabled             = bool
      metric              = string
      namespace           = string
      statistic           = string
      period              = number
      threshold           = number
      comparison_operator = string
      evaluation_periods  = number
      datapoints_to_alarm = number
      treat_missing_data  = string
      actions_enabled     = bool
      description         = string
    })
    deleted = object({
      enabled             = bool
      metric              = string
      namespace           = string
      statistic           = string
      period              = number
      threshold           = number
      comparison_operator = string
      evaluation_periods  = number
      datapoints_to_alarm = number
      treat_missing_data  = string
      actions_enabled     = bool
      description         = string
    })
    oldest = object({
      enabled             = bool
      metric              = string
      namespace           = string
      statistic           = string
      period              = number
      threshold           = number
      comparison_operator = string
      evaluation_periods  = number
      datapoints_to_alarm = number
      treat_missing_data  = string
      actions_enabled     = bool
      description         = string
    })
  })
}


variable "sqs_queues" {
  description = "Map of queues with overrides"
  type = map(object({
    queue_name       = string
    alarm_prefix     = string
    visible_override = optional(map(any))
    deleted_override = optional(map(any))
    oldest_override  = optional(map(any))
    math_override = optional(object({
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
    }))
  }))
}


#### RDS ####

variable "common_rds_instance_names" {
  type        = list(string)
  description = "List of RDS instance identifiers that use common alarm config"
  default     = []
}

variable "common_rds_cluster_names" {
  type        = list(string)
  description = "List of RDS cluster identifiers. Each cluster will expand into WRITER + READER alarms."
}

variable "common_rds_metric_config" {
  description = "Common metric alarm configs for RDS"
  type = object({
    cpu_utilization = object({
      enabled             = bool
      metric              = string
      namespace           = string
      statistic           = string
      period              = number
      threshold           = number
      comparison_operator = string
      evaluation_periods  = number
      datapoints_to_alarm = number
      treat_missing_data  = string
      actions_enabled     = bool
      description         = string
    })
    db_connections = object({
      enabled             = bool
      metric              = string
      namespace           = string
      statistic           = string
      period              = number
      threshold           = number
      comparison_operator = string
      evaluation_periods  = number
      datapoints_to_alarm = number
      treat_missing_data  = string
      actions_enabled     = bool
      description         = string
    })
  })
}

#variable "rds_instances" {
# description = "Map of RDS instances with overrides"
# type = map(object({
#  instance_id             = string
# alarm_prefix            = string
# cpu_override            = optional(map(any))
# db_connections_override = optional(map(any))
# math_override = optional(object({
#   db_cluster_identifier = string
# role                  = string
# enabled               = bool
#  expression            = string
#  label                 = string
# description           = string
# metrics = map(object({
# id        = string
# metric    = string
# namespace = string
# stat      = string
#  period    = number
# }))
# config = object({
# period              = number
#evaluation_periods  = number
#datapoints_to_alarm = number
# comparison_operator = string
#  threshold           = number
#   treat_missing_data  = string
#    actions_enabled     = bool
#   })
#  }))
# }))
#}



variable "rds_instances" {
  description = "Map of RDS instances with overrides"
  type = map(object({
    instance_id             = string
    alarm_prefix            = string
    db_cluster_identifier   = string # <-- top-level
    role                    = string # <-- top-level
    cpu_override            = optional(map(any))
    db_connections_override = optional(map(any))
  }))
}



###### Common ASG names (no overrides) #####


variable "common_asg_names" {
  description = "List of ASG names that will use common alarm configs"
  type        = list(string)
}


####### Common ASG metric configs (CPU, more than desired, less than desired) #####

variable "common_asg_metric_config" {
  description = "Common alarm configurations for ASGs"
  type        = map(any)
}



# Special ASG instances with overrides
variable "asg_instances" {
  description = "Map of special ASG instances with override configs"
  type = map(object({
    asg_name     = string
    alarm_prefix = string

    cpu_override       = optional(map(any))
    more_than_override = optional(map(any))
    less_than_override = optional(map(any))
  }))
}


# Common TG names
variable "common_tg_names" {
  description = "List of Target Group names that will use common alarm configs"
  type        = list(string)
}

# Common TG metric configs
variable "common_tg_metric_config" {
  description = "Common alarm configurations for TGs"
  type        = map(any)
}

# Special TG instances with overrides
variable "tg_instances" {
  description = "Map of special TG instances with override configs"
  type = map(object({
    tg_name      = string
    alarm_prefix = string

    unhealthy_override     = optional(map(any))
    response_time_override = optional(map(any))
  }))
}

variable "tg_alarm_actions" {
  description = "List of alarm action ARNs for TG alarms"
  type        = list(string)
}
