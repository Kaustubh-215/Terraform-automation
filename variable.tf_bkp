#### shared Variables

variable "region" {
  description = "AWS region"
  type        = string
}

variable "aws_profile" {
  description = "AWS CLI profile"
  type        = string
  default     = null
}

variable "environment_name" {
  description = "Environment name prefix"
  type        = string
}

##Writer  Description 

variable "rds_cpu_alarm_description" {
  type        = string
  description = "Description for RDS Writer CPU alarm"
}

variable "rds_connection_alarm_description" {
  type        = string
  description = "Description for RDS Writer DB Connection alarm"
}

#### Reader Description ####

variable "rds_reader_cpu_alarm_description" {
  type        = string
  description = "Description for RDS Reader CPU alarm"
}

variable "rds_reader_connection_alarm_description" {
  type        = string
  description = "Description for RDS Reader DB Connection alarm"
}

variable "rds_cpu_alarm_suffix" {
  description = "Suffix for RDS CPU alarm"
  type        = string
  default     = "-CPU"
}

variable "rds_connection_alarm_suffix" {
  description = "Suffix for RDS DB connections alarm"
  type        = string
  default     = "-Connections"
}

#### SQS Visible Oldest and Deletion description ####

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


variable "sqs_visible_alarm_suffix" {
  description = "Suffix for SQS visible messages alarm"
  type        = string
  default     = "-Visible"
}

variable "sqs_oldest_alarm_suffix" {
  description = "Suffix for SQS oldest message age alarm"
  type        = string
  default     = "-Oldest"
}

variable "sqs_deleted_alarm_suffix" {
  description = "Suffix for SQS deleted messages alarm"
  type        = string
  default     = "-Deleted"
}


variable "asg_cpu_alarm_suffix" {
  description = "Suffix for ASG CPU alarm"
  type        = string
  default     = "-CPU"
}

variable "asg_desired_below_alarm_suffix" {
  description = "Suffix for ASG desired below alarm"
  type        = string
  default     = "-Below"
}

variable "asg_desired_above_alarm_suffix" {
  description = "Suffix for ASG desired above alarm"
  type        = string
  default     = "-Above"
}

#### Alarms actions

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





#### RDS WRITER VARS  ####


variable "enable_instance_01_rds_alarm" {
  type        = bool
  description = "Toggle to enable instance_01 RDS alarm module"
  default     = false
}


variable "instance_01_rds_cluster_identifier" {
  type        = string
  description = "RDS cluster identifier for instance_01"
  default     = "Instance_01"
}

variable "instance_01_rds_display_name" {
  description = "Clean display name for alarms"
  type        = string
  default     = "instance-01"
}

variable "instance_01_writer_cpu_threshold" {
  type    = number
  default = 70
}

variable "instance_01_writer_connection_threshold" {
  type    = number
  default = 1700
}

variable "instance_01_writer_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "instance_01_writer_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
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


#### PROPS-02 WRITER ####


variable "enable_hkdev_us_west_2_props_02_rds_alarm" {
  type        = bool
  description = "Enable RDS alarm module for hkdev-us-west-2-props-02"
  default     = false
}

variable "hkdev_us_west_2_props_02_rds_cluster_identifier" {
  type        = string
  description = "RDS cluster identifier for hkdev-us-west-2-props-02"
  default     = "hkdev-us-west-2-props-02"
}

variable "hkdev_us_west_2_props_02_writer_cpu_threshold" {
  type    = number
  default = 70
}

variable "hkdev_us_west_2_props_02_writer_connection_threshold" {
  type    = number
  default = 1700
}

variable "hkdev_us_west_2_props_02_writer_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "hkdev_us_west_2_props_02_writer_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "hkdev_us_west_2_props_02_writer_cpu_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "hkdev_us_west_2_props_02_writer_connection_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "hkdev_us_west_2_props_02_rds_writer_cpu_alarm_description" {
  type        = string
  description = "CPU alarm description for hkdev-us-west-2-props-02 RDS Writer"
  default     = "CPU alarm description for hkdev-us-west-2-props-02 RDS Writer"
}

variable "hkdev_us_west_2_props_02_rds_writer_connection_alarm_description" {
  type        = string
  description = "Connection alarm description for hkdev-us-west-2-props-02 RDS Writer"
  default     = "Connection alarm description for hkdev-us-west-2-props-02 RDS Writer"
}

variable "hkdev_us_west_2_props_02_writer_cpu_treat_missing_data" {
  type    = string
  default = "missing"
}

variable "hkdev_us_west_2_props_02_writer_connection_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

variable "enable_hkdev_us_west_2_props_02_rds_writer_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for hkdev-us-west-2-props-02 RDS Writer"
  default     = true
}

variable "enable_hkdev_us_west_2_props_02_rds_writer_connection_alarm" {
  type        = bool
  description = "Enable DB connection alarm for hkdev-us-west-2-props-02 RDS Writer"
  default     = true
}

variable "hkdev_us_west_2_props_02_rds_writer_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for hkdev-us-west-2-props-02 Writer CPU alarm"
  default     = true
}

variable "hkdev_us_west_2_props_02_rds_writer_connection_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for hkdev-us-west-2-props-02 Writer DB connection alarm"
  default     = true
}


#### RDS hk_gs_amer_prod_prop_02 WRITER VARS ####



variable "enable_hk_gs_amer_prod_prop_02_rds_alarm" {
  type        = bool
  description = "Enable RDS alarm module for hk_gs_amer_prod_prop_02"
  default     = false
}

variable "hk_gs_amer_prod_prop_02_rds_cluster_identifier" {
  type        = string
  description = "RDS cluster identifier for hk_gs_amer_prod_prop_02"
  default     = "hk_gs_amer_prod_props_02"
}

variable "hk_gs_amer_prod_prop_02_writer_cpu_threshold" {
  type    = number
  default = 70
}

variable "hk_gs_amer_prod_prop_02_writer_connection_threshold" {
  type    = number
  default = 1700
}

variable "hk_gs_amer_prod_prop_02_writer_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "hk_gs_amer_prod_prop_02_writer_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "hk_gs_amer_prod_prop_02_writer_cpu_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "hk_gs_amer_prod_prop_02_writer_connection_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "hk_gs_amer_prod_prop_02_rds_writer_cpu_alarm_description" {
  type        = string
  description = "CPU alarm description for hk_gs_amer_prod_prop_02 RDS Writer"
  default     = "CPU alarm description for hk_gs_amer_prod_prop_02 RDS Writer"
}

variable "hk_gs_amer_prod_prop_02_rds_writer_connection_alarm_description" {
  type        = string
  description = "Connection alarm description for hk_gs_amer_prod_prop_02 RDS Writer"
  default     = "Connection alarm description for hk_gs_amer_prod_prop_02 RDS Writer"
}

variable "hk_gs_amer_prod_prop_02_writer_cpu_treat_missing_data" {
  type    = string
  default = "missing"
}

variable "hk_gs_amer_prod_prop_02_writer_connection_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

variable "enable_hk_gs_amer_prod_prop_02_rds_writer_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for hk_gs_amer_prod_prop_02 RDS Writer"
  default     = true
}

variable "enable_hk_gs_amer_prod_prop_02_rds_writer_connection_alarm" {
  type        = bool
  description = "Enable DB connection alarm for hk_gs_amer_prod_prop_02 RDS Writer"
  default     = true
}

variable "hk_gs_amer_prod_prop_02_rds_writer_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for hk_gs_amer_prod_prop_02 Writer CPU alarm"
  default     = "true"
}

variable "hk_gs_amer_prod_prop_02_rds_writer_connection_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for hk_gs_amer_prod_prop_02 Writer DB connection alarm"
  default     = "true"
}




#### hk-dev-us-west-2-props-03 ######


variable "enable_props_03_rds_alarm" {
  type        = bool
  description = "Toggle to enable instance_01 RDS alarm module"
  default     = false
}


variable "props_03_rds_cluster_identifier" {
  type        = string
  description = "RDS cluster identifier for props_03"
  default     = "hk-dev-us-west-2"
}

variable "props_03_writer_cpu_threshold" {
  type    = number
  default = 70
}

variable "props_03_writer_connection_threshold" {
  type    = number
  default = 1600
}

variable "props_03_writer_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "props_03_writer_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "props_03_writer_cpu_comparison_operator" {
  type    = string
  default = "GreaterThanThreshold"
}

variable "props_03_writer_connection_comparison_operator" {
  type    = string
  default = "GreaterThanThreshold"
}

variable "props_03_writer_cpu_alarm_description" {
  type        = string
  description = "CPU alarm description for props_03 RDS Writer"
  default     = "CPU alarm description for props_03 RDS Writer"
}

variable "props_03_writer_connection_alarm_description" {
  type        = string
  description = "Connection alarm description for  RDS Writer"
  default     = "Connection alarm description for  RDS Writer"
}

variable "props_03_writer_cpu_treat_missing_data" {
  type    = string
  default = "missing"
}

variable "props_03_writer_connection_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

variable "enable_props_03_rds_writer_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for props_03 RDS writer"
  default     = true
}

variable "enable_props_03_rds_writer_connection_alarm" {
  type        = bool
  description = "Enable DB connection alarm for props_03 RDS writer"
  default     = true
}

variable "props_03_rds_writer_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for props_03 writer CPU alarm"
  default     = true
}

variable "props_03_rds_writer_connection_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for props_03 writer DB connection alarm"
  default     = true
}






#### RDS READER VARS ####


variable "instance_01_reader_cpu_threshold" {
  type    = number
  default = 70
}

variable "instance_01_reader_connection_threshold" {
  type    = number
  default = 1600
}

variable "instance_01_reader_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "instance_01_reader_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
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

#### PROPS-02 READER ####

variable "hkdev_us_west_2_props_02_reader_cpu_threshold" {
  type    = number
  default = 70
}

variable "hkdev_us_west_2_props_02_reader_connection_threshold" {
  type    = number
  default = 1000
}

variable "hkdev_us_west_2_props_02_reader_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "hkdev_us_west_2_props_02_reader_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "hkdev_us_west_2_props_02_reader_cpu_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "hkdev_us_west_2_props_02_reader_connection_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "hkdev_us_west_2_props_02_reader_cpu_treat_missing_data" {
  type    = string
  default = "missing"
}

variable "hkdev_us_west_2_props_02_reader_connection_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

variable "hkdev_us_west_2_props_02_rds_reader_cpu_alarm_description" {
  type        = string
  description = "CPU alarm description for hkdev-us-west-2-props-02 RDS Reader"
  default     = "CPU alarm description for hkdev-us-west-2-props-02 RDS Reader"
}

variable "hkdev_us_west_2_props_02_rds_reader_connection_alarm_description" {
  type        = string
  description = "Connection alarm description for hkdev-us-west-2-props-02 RDS Reader"
  default     = "Connection alarm description for hkdev-us-west-2-props-02 RDS Reader"
}

variable "enable_hkdev_us_west_2_props_02_rds_reader_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for hkdev-us-west-2-props-02 RDS Reader"
  default     = true
}

variable "enable_hkdev_us_west_2_props_02_rds_reader_connection_alarm" {
  type        = bool
  description = "Enable DB connection alarm for hkdev-us-west-2-props-02 RDS Reader"
  default     = true
}

variable "hkdev_us_west_2_props_02_rds_reader_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for hkdev-us-west-2-props-02 Reader CPU alarm"
  default     = true
}

variable "hkdev_us_west_2_props_02_rds_reader_connection_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for hkdev-us-west-2-props-02 Reader DB connection alarm"
  default     = true
}





variable "hk_gs_amer_prod_prop_02_reader_cpu_threshold" {
  type    = number
  default = 60
}

variable "hk_gs_amer_prod_prop_02_reader_connection_threshold" {
  type    = number
  default = 1600
}

variable "hk_gs_amer_prod_prop_02_reader_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "hk_gs_amer_prod_prop_02_reader_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "hk_gs_amer_prod_prop_02_reader_cpu_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "hk_gs_amer_prod_prop_02_reader_connection_comparison_operator" {
  type    = string
  default = "GreaterThanOrEqualToThreshold"
}

variable "hk_gs_amer_prod_prop_02_reader_cpu_treat_missing_data" {
  type    = string
  default = "missing"
}

variable "hk_gs_amer_prod_prop_02_reader_connection_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

variable "hk_gs_amer_prod_prop_02_rds_reader_cpu_alarm_description" {
  type        = string
  description = "CPU alarm description for hk_gs_amer_prod_prop_02 RDS Reader"
  default     = "CPU alarm description for hk_gs_amer_prod_prop_02 RDS Reader"
}

variable "hk_gs_amer_prod_prop_02_rds_reader_connection_alarm_description" {
  type        = string
  description = "Connection alarm description for hk_gs_amer_prod_prop_02 RDS Reader"
  default     = "Connection alarm description for hk_gs_amer_prod_prop_02 RDS Reader"
}

variable "enable_hk_gs_amer_prod_prop_02_rds_reader_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for hk_gs_amer_prod_prop_02 RDS Reader"
  default     = true
}

variable "enable_hk_gs_amer_prod_prop_02_rds_reader_connection_alarm" {
  type        = bool
  description = "Enable DB connection alarm for hk_gs_amer_prod_prop_02 RDS Reader"
  default     = true
}

variable "hk_gs_amer_prod_prop_02_rds_reader_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for hk_gs_amer_prod_prop_02 Reader CPU alarm"
  default     = "true"
}

variable "hk_gs_amer_prod_prop_02_rds_reader_connection_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for hk_gs_amer_prod_prop_02 Reader DB connection alarm"
  default     = "true"
}





variable "props_03_reader_cpu_threshold" {
  type    = number
  default = 65
}

variable "props_03_reader_connection_threshold" {
  type    = number
  default = 1500
}

variable "props_03_reader_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "props_03_reader_connection_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "props_03_reader_cpu_comparison_operator" {
  type    = string
  default = "GreaterThanThreshold"
}

variable "props_03_reader_connection_comparison_operator" {
  type    = string
  default = "GreaterThanThreshold"
}

variable "props_03_reader_cpu_alarm_description" {
  type        = string
  description = "CPU alarm description for props_03 RDS Reader"
  default     = "CPU alarm description for props_03 RDS Reader"
}

variable "props_03_reader_connection_alarm_description" {
  type        = string
  description = "Connection alarm description for  RDS Reader"
  default     = "Connection alarm description for  RDS Reader"
}

variable "props_03_reader_cpu_treat_missing_data" {
  type    = string
  default = "missing"
}

variable "props_03_reader_connection_treat_missing_data" {
  type    = string
  default = "notBreaching"
}

variable "enable_props_03_rds_reader_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for props_03 RDS reader"
  default     = true
}

variable "enable_props_03_rds_reader_connection_alarm" {
  type        = bool
  description = "Enable DB connection alarm for props_03 RDS reader"
  default     = true
}

variable "props_03_rds_reader_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for props_03 reader CPU alarm"
  default     = true
}

variable "props_03_rds_reader_connection_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for props_03 reader DB connection alarm"
  default     = true
}






#### SQS PUSH DOWN TO SLAVE VARS ####



variable "enable_sqs_push_down_to_slave_alarm" {
  type        = bool
  description = "Enable SQS alarm module for push-down-to-slave"
  default     = true
}

variable "sqs_push_down_to_slave_queue_name" {
  type        = string
  description = "Queue name for push-down-to-slave"
  default     = "sqs_push_down_to_slave"
}

variable "sqs_push_down_to_slave_visible_threshold" {
  type        = number
  description = "Threshold for ApproximateNumberOfMessagesVisible"
  default     = 170
}

variable "sqs_push_down_to_slave_oldest_message_age_threshold" {
  type        = number
  description = "Threshold for ApproximateAgeOfOldestMessage"
  default     = 270
}

variable "sqs_push_down_to_slave_deleted_messages_threshold" {
  type        = number
  description = "Threshold for NumberOfMessagesDeleted"
  default     = 5
}

variable "sqs_push_down_to_slave_visible_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for visible messages"
  default = {
    period              = 300
    evaluation_periods  = 3
    datapoints_to_alarm = 3
    statistic           = "Average"
  }
}

variable "sqs_push_down_to_slave_oldest_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for oldest message age"
  default = {
    period              = 120
    evaluation_periods  = 3
    datapoints_to_alarm = 3
    statistic           = "Average"
  }
}

variable "sqs_push_down_to_slave_deleted_messages_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for deleted messages"
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Sum"
  }
}

variable "sqs_push_down_to_slave_visible_comparison_operator" {
  type        = string
  description = "Comparison operator for visible messages alarm"
  default     = "GreaterThanThreshold"
}

variable "sqs_push_down_to_slave_oldest_message_comparison_operator" {
  type        = string
  description = "Comparison operator for oldest message age alarm"
  default     = "GreaterThanOrEqualToThreshold"
}

variable "sqs_push_down_to_slave_deleted_messages_comparison_operator" {
  type        = string
  description = "Comparison operator for deleted messages alarm"
  default     = "LessThanThreshold"
}

variable "sqs_push_down_to_slave_visible_treat_missing_data" {
  type        = string
  description = "Missing data treatment for visible messages alarm"
  default     = "breaching"
}

variable "sqs_push_down_to_slave_oldest_treat_missing_data" {
  type        = string
  description = "Missing data treatment for oldest message age alarm"
  default     = "notBreaching"
}

variable "sqs_push_down_to_slave_deleted_messages_treat_missing_data" {
  type        = string
  description = "Missing data treatment for deleted messages alarm"
  default     = "missing"
}

variable "sqs_push_down_to_slave_visible_messages_alarm_description" {
  type        = string
  description = "Description for SQS visible messages alarm"
  default     = "Triggers when visible messages exceed threshold for sqs-push-down-to-slave"
}

variable "sqs_push_down_to_slave_oldest_messages_alarm_description" {
  type        = string
  description = "Description for SQS oldest message age alarm"
  default     = "Triggers when oldest message age exceeds threshold for sqs-push-down-to-slave"
}

variable "sqs_push_down_to_slave_deleted_messages_alarm_description" {
  type        = string
  description = "Description for SQS deleted messages alarm"
  default     = "Triggers when deletion rate drops below threshold for sqs-push-down-to-slave"
}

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
  default     = true
}

variable "sqs_push_down_to_slave_oldest_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for oldest message age alarm"
  default     = true
}

variable "sqs_push_down_to_slave_deleted_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for deleted messages alarm"
  default     = true
}




#### SQS NIGHT-AUDIT VARS ####


variable "enable_sqs_night_audit_alarm" {
  type        = bool
  description = "Enable SQS alarm module for night-audit"
  default     = true
}

variable "sqs_night_audit_queue_name" {
  type        = string
  description = "Queue name for night-audit"
  default     = "sqs-night-audit"
}

variable "sqs_night_audit_visible_threshold" {
  type        = number
  description = "Threshold for ApproximateNumberOfMessagesVisible"
  default     = 500
}

variable "sqs_night_audit_oldest_message_age_threshold" {
  type        = number
  description = "Threshold for ApproximateAgeOfOldestMessage"
  default     = 400
}

variable "sqs_night_audit_deleted_messages_threshold" {
  type        = number
  description = "Threshold for NumberOfMessagesDeleted"
  default     = 50
}

variable "sqs_night_audit_visible_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for visible messages"
  default = {
    period              = 300
    evaluation_periods  = 3
    datapoints_to_alarm = 3
    statistic           = "Average"
  }
}

variable "sqs_night_audit_oldest_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for oldest message age"
  default = {
    period              = 120
    evaluation_periods  = 3
    datapoints_to_alarm = 3
    statistic           = "Average"
  }
}

variable "sqs_night_audit_deleted_messages_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for deleted messages"
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Sum"
  }
}

variable "sqs_night_audit_visible_comparison_operator" {
  type        = string
  description = "Comparison operator for visible messages alarm"
  default     = "GreaterThanThreshold"
}

variable "sqs_night_audit_oldest_message_comparison_operator" {
  type        = string
  description = "Comparison operator for oldest message age alarm"
  default     = "GreaterThanOrEqualToThreshold"
}

variable "sqs_night_audit_deleted_messages_comparison_operator" {
  type        = string
  description = "Comparison operator for deleted messages alarm"
  default     = "LessThanThreshold"
}

variable "sqs_night_audit_visible_treat_missing_data" {
  type        = string
  description = "Missing data treatment for visible messages alarm"
  default     = "breaching"
}

variable "sqs_night_audit_oldest_treat_missing_data" {
  type        = string
  description = "Missing data treatment for oldest message age alarm"
  default     = "notBreaching"
}

variable "sqs_night_audit_deleted_messages_treat_missing_data" {
  type        = string
  description = "Missing data treatment for deleted messages alarm"
  default     = "missing"
}

variable "sqs_night_audit_visible_messages_alarm_description" {
  type        = string
  description = "Description for SQS visible messages alarm"
  default     = "Triggers when visible messages exceed threshold for sqs_night_audit"
}

variable "sqs_night_audit_oldest_messages_alarm_description" {
  type        = string
  description = "Description for SQS oldest message age alarm"
  default     = "Triggers when oldest message age exceeds threshold for sqs_night_audit"
}

variable "sqs_night_audit_deleted_messages_alarm_description" {
  type        = string
  description = "Description for SQS deleted messages alarm"
  default     = "Triggers when deletion rate drops below threshold for sqs_night_audit"
}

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
  default     = true
}

variable "sqs_night_audit_oldest_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for oldest message age alarm"
  default     = true
}

variable "sqs_night_audit_deleted_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for deleted messages alarm"
  default     = true
}




#### SQS hk-sqs-rate-calendar-worker 0783 VARS ####



variable "enable_sqs_rate_calendar_worker_0783_alarm" {
  type        = bool
  description = "Enable SQS alarm module for rate-calendar-worker-0783"
  default     = true
}

variable "sqs_rate_calendar_worker_0783_queue_name" {
  type        = string
  description = "Queue name for rate-calendar-worker-0783"
  default     = "hk-sqs-rate-calendar-worker-0783"
}

variable "sqs_rate_calendar_worker_0783_visible_threshold" {
  type        = number
  description = "Threshold for ApproximateNumberOfMessagesVisible"
  default     = 500
}

variable "sqs_rate_calendar_worker_0783_oldest_message_age_threshold" {
  type        = number
  description = "Threshold for ApproximateAgeOfOldestMessage"
  default     = 400
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_threshold" {
  type        = number
  description = "Threshold for NumberOfMessagesDeleted"
  default     = 50
}

variable "sqs_rate_calendar_worker_0783_visible_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for visible messages"
  default = {
    period              = 300
    evaluation_periods  = 3
    datapoints_to_alarm = 3
    statistic           = "Average"
  }
}

variable "sqs_rate_calendar_worker_0783_oldest_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for oldest message age"
  default = {
    period              = 120
    evaluation_periods  = 3
    datapoints_to_alarm = 3
    statistic           = "Average"
  }
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for deleted messages"
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Sum"
  }
}

variable "sqs_rate_calendar_worker_0783_visible_comparison_operator" {
  type        = string
  description = "Comparison operator for visible messages alarm"
  default     = "GreaterThanThreshold"
}

variable "sqs_rate_calendar_worker_0783_oldest_message_comparison_operator" {
  type        = string
  description = "Comparison operator for oldest message age alarm"
  default     = "GreaterThanOrEqualToThreshold"
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_comparison_operator" {
  type        = string
  description = "Comparison operator for deleted messages alarm"
  default     = "LessThanThreshold"
}

variable "sqs_rate_calendar_worker_0783_visible_treat_missing_data" {
  type        = string
  description = "Missing data treatment for visible messages alarm"
  default     = "breaching"
}

variable "sqs_rate_calendar_worker_0783_oldest_treat_missing_data" {
  type        = string
  description = "Missing data treatment for oldest message age alarm"
  default     = "notBreaching"
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_treat_missing_data" {
  type        = string
  description = "Missing data treatment for deleted messages alarm"
  default     = "missing"
}

variable "sqs_rate_calendar_worker_0783_visible_messages_alarm_description" {
  type        = string
  description = "Description for SQS visible messages alarm"
  default     = "Triggers when visible messages exceed threshold for sqs_rate_calendar_worker_0783"
}

variable "sqs_rate_calendar_worker_0783_oldest_messages_alarm_description" {
  type        = string
  description = "Description for SQS oldest message age alarm"
  default     = "Triggers when oldest message age exceeds threshold for sqs_rate_calendar_worker_0783"
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_alarm_description" {
  type        = string
  description = "Description for SQS deleted messages alarm"
  default     = "Triggers when deletion rate drops below threshold for sqs_rate_calendar_worker_0783"
}

variable "enable_sqs_rate_calendar_worker_0783_visible_messages_alarm" {
  type        = bool
  description = "Enable visible messages alarm for rate-calendar-worker-0783 queue"
  default     = true
}

variable "enable_sqs_rate_calendar_worker_0783_oldest_messages_alarm" {
  type        = bool
  description = "Enable oldest message age alarm for rate-calendar-worker-0783 queue"
  default     = true
}

variable "enable_sqs_rate_calendar_worker_0783_deleted_messages_alarm" {
  type        = bool
  description = "Enable deleted messages alarm for rate-calendar-worker-0783 queue"
  default     = true
}

variable "sqs_rate_calendar_worker_0783_visible_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for visible messages alarm"
  default     = true
}

variable "sqs_rate_calendar_worker_0783_oldest_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for oldest message age alarm"
  default     = true
}

variable "sqs_rate_calendar_worker_0783_deleted_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for deleted messages alarm"
  default     = true
}



variable "unit" {
  type        = string
  description = "Unit of measurement for SQS metrics (e.g., Count, Seconds)"
  default     = "Count"
}



#### SQS hk-sqs-rate-calendar-worker 0784 VARS ####


variable "enable_sqs_rate_calendar_worker_0784_alarm" {
  type        = bool
  description = "Enable SQS alarm module for rate-calendar-worker-0784"
  default     = true
}

variable "sqs_rate_calendar_worker_0784_queue_name" {
  type        = string
  description = "Queue name for rate-calendar-worker-0784"
  default     = "hk-sqs-rate-calendar-worker-0784"
}

variable "sqs_rate_calendar_worker_0784_visible_threshold" {
  type        = number
  description = "Threshold for ApproximateNumberOfMessagesVisible"
  default     = 500
}

variable "sqs_rate_calendar_worker_0784_oldest_message_age_threshold" {
  type        = number
  description = "Threshold for ApproximateAgeOfOldestMessage"
  default     = 400
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_threshold" {
  type        = number
  description = "Threshold for NumberOfMessagesDeleted"
  default     = 50
}

variable "sqs_rate_calendar_worker_0784_visible_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for visible messages"
  default = {
    period              = 300
    evaluation_periods  = 3
    datapoints_to_alarm = 3
    statistic           = "Average"
  }
}

variable "sqs_rate_calendar_worker_0784_oldest_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for oldest message age"
  default = {
    period              = 120
    evaluation_periods  = 3
    datapoints_to_alarm = 3
    statistic           = "Average"
  }
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for deleted messages"
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Sum"
  }
}

variable "sqs_rate_calendar_worker_0784_visible_comparison_operator" {
  type        = string
  description = "Comparison operator for visible messages alarm"
  default     = "GreaterThanThreshold"
}

variable "sqs_rate_calendar_worker_0784_oldest_message_comparison_operator" {
  type        = string
  description = "Comparison operator for oldest message age alarm"
  default     = "GreaterThanOrEqualToThreshold"
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_comparison_operator" {
  type        = string
  description = "Comparison operator for deleted messages alarm"
  default     = "LessThanThreshold"
}

variable "sqs_rate_calendar_worker_0784_visible_treat_missing_data" {
  type        = string
  description = "Missing data treatment for visible messages alarm"
  default     = "breaching"
}

variable "sqs_rate_calendar_worker_0784_oldest_treat_missing_data" {
  type        = string
  description = "Missing data treatment for oldest message age alarm"
  default     = "notBreaching"
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_treat_missing_data" {
  type        = string
  description = "Missing data treatment for deleted messages alarm"
  default     = "missing"
}

variable "sqs_rate_calendar_worker_0784_visible_messages_alarm_description" {
  type        = string
  description = "Description for SQS visible messages alarm"
  default     = "Triggers when visible messages exceed threshold for sqs_rate_calendar_worker_0784"
}

variable "sqs_rate_calendar_worker_0784_oldest_messages_alarm_description" {
  type        = string
  description = "Description for SQS oldest message age alarm"
  default     = "Triggers when oldest message age exceeds threshold for sqs_rate_calendar_worker_0784"
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_alarm_description" {
  type        = string
  description = "Description for SQS deleted messages alarm"
  default     = "Triggers when deletion rate drops below threshold for sqs_rate_calendar_worker_0784"
}

variable "enable_sqs_rate_calendar_worker_0784_visible_messages_alarm" {
  type        = bool
  description = "Enable visible messages alarm for rate-calendar-worker-0784 queue"
  default     = true
}

variable "enable_sqs_rate_calendar_worker_0784_oldest_messages_alarm" {
  type        = bool
  description = "Enable oldest message age alarm for rate-calendar-worker-0784 queue"
  default     = true
}

variable "enable_sqs_rate_calendar_worker_0784_deleted_messages_alarm" {
  type        = bool
  description = "Enable deleted messages alarm for rate-calendar-worker-0784 queue"
  default     = true
}

variable "sqs_rate_calendar_worker_0784_visible_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for visible messages alarm"
  default     = true
}

variable "sqs_rate_calendar_worker_0784_oldest_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for oldest message age alarm"
  default     = true
}

variable "sqs_rate_calendar_worker_0784_deleted_messages_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for deleted messages alarm"
  default     = true
}




### Composite Alarm ###


# Composite Alarm 01 (e.g., Queues 0783 and 0784)
variable "enable_sqs_composite_alarm_01" {
  description = "Enable composite alarm for Queues 01 (e.g., 0783 and 0784)"
  type        = bool
}

variable "sqs_composite_alarm_01_name" {
  description = "Name of the composite alarm for Queues 01"
  type        = string
}

variable "sqs_composite_alarm_01_description" {
  description = "Description of the composite alarm for Queues 01"
  type        = string
}

variable "sqs_composite_alarm_01_actions_enabled" {
  description = "Whether actions are enabled for composite alarm 01"
  type        = bool
}

variable "sqs_composite_alarm_01_rule" {
  description = "Alarm rule logic for composite alarm 01"
  type        = string
}

variable "enable_sqs_composite_alarm_02" {
  description = "Enable composite alarm for Queues 02"
  type        = bool
}

variable "sqs_composite_alarm_02_name" {
  description = "Name of the composite alarm for Queues 02"
  type        = string
}

variable "sqs_composite_alarm_02_description" {
  description = "Description of the composite alarm for Queues 02"
  type        = string
}

variable "sqs_composite_alarm_02_actions_enabled" {
  description = "Whether actions are enabled for composite alarm 02"
  type        = bool
}

variable "sqs_composite_alarm_02_rule" {
  description = "Alarm rule logic for composite alarm 02"
  type        = string
}



#### ASG v4-reports ####


variable "v4_reports_asg_name" {
  type        = string
  description = "ASG name for v4-reports"
  default     = "v4-reports"
}

# -------------------------------
# CPU Alarm
# -------------------------------
variable "enable_asg_v4_reports_cpu_alarm" {
  type        = bool
  description = "Enable CPU alarm for ASG v4-reports"
  default     = true
}

variable "v4_reports_asg_cpu_threshold" {
  type        = number
  description = "CPU threshold for ASG v4-reports"
  default     = 60
}

variable "v4_reports_asg_cpu_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for ASG v4-reports CPU"
  default = {
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
  }
}

variable "v4_reports_asg_cpu_comparison_operator" {
  type        = string
  description = "Comparison operator for ASG v4-reports CPU alarm"
  default     = "GreaterThanThreshold"
}

variable "v4_reports_asg_cpu_treat_missing_data" {
  type        = string
  description = "Missing data treatment for ASG v4-reports CPU alarm"
  default     = "missing"
}

variable "v4_reports_asg_cpu_alarm_description" {
  type        = string
  description = "Description for ASG v4-reports CPU alarm"
  default     = "CPU utilization alarm for ASG v4-reports"
}

variable "v4_reports_asg_cpu_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for ASG v4-reports CPU alarm"
  default     = true
}

# -------------------------------
# Desired Capacity Below Alarm
# -------------------------------
variable "enable_asg_v4_reports_desired_below_alarm" {
  type        = bool
  description = "Enable desired below alarm for ASG v4-reports"
  default     = true
}

variable "v4_reports_asg_desired_below_threshold" {
  type        = number
  description = "Desired capacity below threshold for ASG v4-reports"
  default     = 2
}

variable "v4_reports_asg_desired_below_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for ASG v4-reports desired below"
  default = {
    period              = 300
    evaluation_periods  = 1
    datapoints_to_alarm = 1
    statistic           = "Minimum"
  }
}

variable "v4_reports_asg_desired_below_comparison_operator" {
  type        = string
  description = "Comparison operator for ASG v4-reports desired below alarm"
  default     = "LessThanThreshold"
}

variable "v4_reports_asg_desired_below_treat_missing_data" {
  type        = string
  description = "Missing data treatment for ASG v4-reports desired below alarm"
  default     = "missing"
}

variable "v4_reports_asg_desired_below_alarm_description" {
  type        = string
  description = "Description for ASG v4-reports desired below alarm"
  default     = "Desired capacity below alarm for ASG v4-reports"
}

variable "v4_reports_asg_desired_below_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for ASG v4-reports desired below alarm"
  default     = true
}

# -------------------------------
# Desired Capacity Above Alarm
# -------------------------------
variable "enable_asg_v4_reports_desired_above_alarm" {
  type        = bool
  description = "Enable desired above alarm for ASG v4-reports"
  default     = true
}

variable "v4_reports_asg_desired_above_threshold" {
  type        = number
  description = "Desired capacity above threshold for ASG v4-reports"
  default     = 3
}

variable "v4_reports_asg_desired_above_alarm_config" {
  type = object({
    period              = number
    evaluation_periods  = number
    datapoints_to_alarm = number
    statistic           = string
  })
  description = "Alarm config for ASG v4-reports desired above"
  default = {
    period              = 300
    evaluation_periods  = 1
    datapoints_to_alarm = 1
    statistic           = "Maximum"
  }
}

variable "v4_reports_asg_desired_above_comparison_operator" {
  type        = string
  description = "Comparison operator for ASG v4-reports desired above alarm"
  default     = "GreaterThanThreshold"
}

variable "v4_reports_asg_desired_above_treat_missing_data" {
  type        = string
  description = "Missing data treatment for ASG v4-reports desired above alarm"
  default     = "missing"
}

variable "v4_reports_asg_desired_above_alarm_description" {
  type        = string
  description = "Description for ASG v4-reports desired above alarm"
  default     = "Desired capacity above alarm for ASG v4-reports"
}

variable "v4_reports_asg_desired_above_alarm_actions_enabled" {
  type        = bool
  description = "Enable SNS actions for ASG v4-reports desired above alarm"
  default     = true
}





