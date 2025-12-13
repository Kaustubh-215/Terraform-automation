region      = "us-east-1"
aws_profile = "default"
environment_name    = "hk-dev"

#### RDS WRITER #### 

#rds_cpu_alarm_suffix        = "-CPU"
#rds_connection_alarm_suffix = "-Connections"

enable_instance_01_rds_alarm       = true
instance_01_rds_cluster_identifier = "HK-instance-01"
instance_01_rds_display_name       = "instance-01"
instance_01_writer_cpu_threshold        = 80
instance_01_writer_connection_threshold = 1200
instance_01_writer_cpu_alarm_config = {
  period              = 180
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}
instance_01_writer_connection_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}
instance_01_writer_cpu_comparison_operator        = "GreaterThanThreshold"
instance_01_writer_connection_comparison_operator = "GreaterThanThreshold"
instance_01_writer_cpu_treat_missing_data         = "missing"
instance_01_writer_connection_treat_missing_data  = "notBreaching"
rds_cpu_alarm_description                         = "Alarm Triggers When CPU utilization Exceeds Threshold"
rds_connection_alarm_description                  = "Alarm Triggers When Database connections Exceeds Threshold "
enable_instance_01_rds_writer_cpu_alarm           = true
enable_instance_01_rds_writer_connection_alarm    = false
instance_01_rds_writer_cpu_alarm_actions_enabled              = false
instance_01_rds_writer_connection_alarm_actions_enabled       = false



####  PROPS_02 ####

enable_hkdev_us_west_2_props_02_rds_alarm       = false
hkdev_us_west_2_props_02_rds_cluster_identifier = "hkdev-us-west-2-props-02"

hkdev_us_west_2_props_02_writer_cpu_threshold        = 75
hkdev_us_west_2_props_02_writer_connection_threshold = 1200

hkdev_us_west_2_props_02_writer_cpu_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}

hkdev_us_west_2_props_02_writer_connection_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}

hkdev_us_west_2_props_02_writer_cpu_comparison_operator        = "GreaterThanThreshold"
hkdev_us_west_2_props_02_writer_connection_comparison_operator = "GreaterThanThreshold"

hkdev_us_west_2_props_02_writer_cpu_treat_missing_data         = "missing"
hkdev_us_west_2_props_02_writer_connection_treat_missing_data  = "notBreaching"

hkdev_us_west_2_props_02_rds_writer_cpu_alarm_description      = "CPU utilization alarm for hkdev_us_west_2_props_02 RDS Writer"
hkdev_us_west_2_props_02_rds_writer_connection_alarm_description = "Database connections alarm for hkdev_us_west_2_props_02 RDS Writer"

enable_hkdev_us_west_2_props_02_rds_writer_cpu_alarm           = true
enable_hkdev_us_west_2_props_02_rds_writer_connection_alarm    = true

hkdev_us_west_2_props_02_rds_writer_cpu_alarm_actions_enabled        = true
hkdev_us_west_2_props_02_rds_writer_connection_alarm_actions_enabled = true


#### Props_03 ####


enable_props_03_rds_alarm       = false
props_03_rds_cluster_identifier = "hk-dev-us-west-2-props-03"

props_03_writer_cpu_threshold        = 80
props_03_writer_connection_threshold = 1200

props_03_writer_cpu_alarm_config = {
  period              = 180
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}

props_03_writer_connection_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}

props_03_writer_cpu_comparison_operator        = "GreaterThanThreshold"
props_03_writer_connection_comparison_operator = "GreaterThanThreshold"

props_03_writer_cpu_treat_missing_data         = "missing"
props_03_writer_connection_treat_missing_data  = "notBreaching"

props_03_writer_cpu_alarm_description          = "Alarm triggers when CPU utilization exceeds threshold for props_03 writer"
props_03_writer_connection_alarm_description   = "Alarm triggers when DB connections exceed threshold for props_03 writer"

enable_props_03_rds_writer_cpu_alarm           = true
enable_props_03_rds_writer_connection_alarm    = true

props_03_rds_writer_cpu_alarm_actions_enabled        = true
props_03_rds_writer_connection_alarm_actions_enabled = true





#### RDS READER ####

instance_01_reader_cpu_threshold        = 70
instance_01_reader_connection_threshold = 100
instance_01_reader_cpu_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}
instance_01_reader_connection_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}
instance_01_reader_cpu_comparison_operator        = "GreaterThanThreshold"
instance_01_reader_connection_comparison_operator = "GreaterThanThreshold"
instance_01_reader_cpu_treat_missing_data         = "missing"
instance_01_reader_connection_treat_missing_data  = "notBreaching"
rds_reader_cpu_alarm_description        = "CPU utilization alarm for instance-01 RDS Reader"
rds_reader_connection_alarm_description = "Database connections alarm for instance-01 RDS Reader"
enable_instance_01_rds_reader_cpu_alarm        = false
enable_instance_01_rds_reader_connection_alarm = true
instance_01_rds_reader_cpu_alarm_actions_enabled              = true
instance_01_rds_reader_connection_alarm_actions_enabled       = true

#### PROPS_02 ####


hkdev_us_west_2_props_02_reader_cpu_threshold        = 75
hkdev_us_west_2_props_02_reader_connection_threshold = 1200

hkdev_us_west_2_props_02_reader_cpu_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}

hkdev_us_west_2_props_02_reader_connection_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}

hkdev_us_west_2_props_02_reader_cpu_comparison_operator        = "GreaterThanThreshold"
hkdev_us_west_2_props_02_reader_connection_comparison_operator = "GreaterThanThreshold"

hkdev_us_west_2_props_02_reader_cpu_treat_missing_data         = "missing"
hkdev_us_west_2_props_02_reader_connection_treat_missing_data  = "notBreaching"

hkdev_us_west_2_props_02_rds_reader_cpu_alarm_description      = "CPU utilization alarm for hkdev_us_west_2_props_02 RDS reader"
hkdev_us_west_2_props_02_rds_reader_connection_alarm_description = "Database connections alarm for hkdev_us_west_2_props_02 RDS reader"

enable_hkdev_us_west_2_props_02_rds_reader_cpu_alarm           = true
enable_hkdev_us_west_2_props_02_rds_reader_connection_alarm    = true

hkdev_us_west_2_props_02_rds_reader_cpu_alarm_actions_enabled        = true
hkdev_us_west_2_props_02_rds_reader_connection_alarm_actions_enabled = true



#### Props_03 ####


props_03_reader_cpu_threshold        = 70
props_03_reader_connection_threshold = 1000

props_03_reader_cpu_alarm_config = {
  period              = 180
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}

props_03_reader_connection_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}

props_03_reader_cpu_comparison_operator        = "GreaterThanThreshold"
props_03_reader_connection_comparison_operator = "GreaterThanThreshold"

props_03_reader_cpu_treat_missing_data         = "missing"
props_03_reader_connection_treat_missing_data  = "notBreaching"

props_03_reader_cpu_alarm_description          = "Alarm triggers when CPU utilization exceeds threshold for props_03 reader"
props_03_reader_connection_alarm_description   = "Alarm triggers when DB connections exceed threshold for props_03 reader"

enable_props_03_rds_reader_cpu_alarm           = true
enable_props_03_rds_reader_connection_alarm    = true

props_03_rds_reader_cpu_alarm_actions_enabled        = true
props_03_rds_reader_connection_alarm_actions_enabled = true




#### SQS push-down-to-slave ####

#sqs_visible_alarm_suffix  = "-Visible"
#sqs_oldest_alarm_suffix   = "-Oldest"
#sqs_deleted_alarm_suffix  = "-Deleted"

enable_sqs_push_down_to_slave_alarm = false
sqs_push_down_to_slave_queue_name   = "sqs-push-down-to-slave"
sqs_push_down_to_slave_visible_threshold            = 500
sqs_push_down_to_slave_oldest_message_age_threshold  = 400
sqs_push_down_to_slave_deleted_messages_threshold    = 50

sqs_push_down_to_slave_visible_alarm_config = {
  period              = 300
  evaluation_periods  = 3
  datapoints_to_alarm = 3
  statistic           = "Average"
}
sqs_push_down_to_slave_oldest_alarm_config = {
  period              = 120
  evaluation_periods  = 3
  datapoints_to_alarm = 3
  statistic           = "Average"
}
sqs_push_down_to_slave_deleted_messages_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Sum"
}

sqs_push_down_to_slave_visible_comparison_operator        = "GreaterThanThreshold"
sqs_push_down_to_slave_oldest_message_comparison_operator = "GreaterThanOrEqualToThreshold"
sqs_push_down_to_slave_deleted_messages_comparison_operator = "LessThanThreshold"

sqs_push_down_to_slave_visible_treat_missing_data = "breaching"
sqs_push_down_to_slave_oldest_treat_missing_data  = "notBreaching"
sqs_push_down_to_slave_deleted_messages_treat_missing_data = "missing"
sqs_push_down_to_slave_visible_messages_alarm_description  = "Triggers when visible messages exceed threshold"
sqs_push_down_to_slave_oldest_messages_alarm_description   = "Triggers when oldest message age exceeds threshold"
sqs_push_down_to_slave_deleted_messages_alarm_description  = "Triggers when deletion rate drops below threshold"
enable_sqs_push_down_to_slave_visible_messages_alarm  = true
enable_sqs_push_down_to_slave_oldest_messages_alarm   = true
enable_sqs_push_down_to_slave_deleted_messages_alarm  = true
sqs_push_down_to_slave_visible_messages_alarm_actions_enabled  = true
sqs_push_down_to_slave_oldest_messages_alarm_actions_enabled   = true
sqs_push_down_to_slave_deleted_messages_alarm_actions_enabled  = true

#### SQS night-audit ####

enable_sqs_night_audit_alarm       = true
sqs_night_audit_queue_name         = "hkdev-sqs-night-audit"
sqs_night_audit_visible_threshold            = 1
sqs_night_audit_oldest_message_age_threshold  = 500
sqs_night_audit_deleted_messages_threshold    = 2
sqs_night_audit_oldest_message_age_threshold  = 400
sqs_night_audit_deleted_messages_threshold    = 3

sqs_night_audit_visible_alarm_config = {
  period              = 60
  evaluation_periods  = 5
  datapoints_to_alarm = 5
  statistic           = "Average"
}
sqs_night_audit_oldest_alarm_config = {
  period              = 60
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}
sqs_night_audit_deleted_messages_alarm_config = {
  period              = 60
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  statistic           = "Sum"
}

sqs_night_audit_visible_comparison_operator        = "GreaterThanThreshold"
sqs_night_audit_oldest_message_comparison_operator = "GreaterThanThreshold"
sqs_night_audit_deleted_messages_comparison_operator = "LessThanThreshold"

sqs_night_audit_visible_treat_missing_data = "missing"
sqs_night_audit_oldest_treat_missing_data  = "missing"
sqs_night_audit_deleted_messages_treat_missing_data  = "missing"
sqs_night_audit_visible_messages_alarm_description  = "Triggers when visible messages exceed threshold for night-audit queue"
sqs_night_audit_oldest_messages_alarm_description   = "Triggers when oldest message age exceeds threshold for night-audit queue"
sqs_night_audit_deleted_messages_alarm_description  = "Triggers when deletion rate drops below threshold for night-audit queue"
enable_sqs_night_audit_visible_messages_alarm  = true
enable_sqs_night_audit_oldest_messages_alarm   = true
enable_sqs_night_audit_deleted_messages_alarm  = true
sqs_night_audit_visible_messages_alarm_actions_enabled  = false
sqs_night_audit_oldest_messages_alarm_actions_enabled   = false
sqs_night_audit_deleted_messages_alarm_actions_enabled  = false


#### SQS Rate Calendar Worker 0783 ####

enable_sqs_rate_calendar_worker_0783_alarm       = false
sqs_rate_calendar_worker_0783_queue_name         = "sqs-rate-calendar-worker-0783"
sqs_rate_calendar_worker_0783_visible_threshold            = 120
sqs_rate_calendar_worker_0783_oldest_message_age_threshold = 400
sqs_rate_calendar_worker_0783_deleted_messages_threshold   = 60

sqs_rate_calendar_worker_0783_visible_alarm_config = {
  period              = 60
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Sum"
}

sqs_rate_calendar_worker_0783_oldest_alarm_config = {
  period              = 60
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Maximum"
}

sqs_rate_calendar_worker_0783_deleted_messages_alarm_config = {
  period              = 60
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Sum"
}

sqs_rate_calendar_worker_0783_visible_comparison_operator        = "GreaterThanThreshold"
sqs_rate_calendar_worker_0783_oldest_message_comparison_operator = "GreaterThanOrEqualToThreshold"
sqs_rate_calendar_worker_0783_deleted_messages_comparison_operator = "LessThanThreshold"

sqs_rate_calendar_worker_0783_visible_treat_missing_data         = "missing"
sqs_rate_calendar_worker_0783_oldest_treat_missing_data          = "notBreaching"
sqs_rate_calendar_worker_0783_deleted_messages_treat_missing_data = "missing"
sqs_rate_calendar_worker_0783_visible_messages_alarm_description  = "Triggers when visible messages exceed threshold for calendar-worker-0783"
sqs_rate_calendar_worker_0783_oldest_messages_alarm_description   = "Triggers when oldest message age exceeds threshold for calendar-worker-0783"
sqs_rate_calendar_worker_0783_deleted_messages_alarm_description  = "Triggers when deletion rate drops below threshold for calendar-worker-0783"
enable_sqs_rate_calendar_worker_0783_visible_messages_alarm  = true
enable_sqs_rate_calendar_worker_0783_oldest_messages_alarm   = true
enable_sqs_rate_calendar_worker_0783_deleted_messages_alarm  = true
sqs_rate_calendar_worker_0783_visible_messages_alarm_actions_enabled  = true
sqs_rate_calendar_worker_0783_oldest_messages_alarm_actions_enabled   = true
sqs_rate_calendar_worker_0783_deleted_messages_alarm_actions_enabled  = true

unit = "Count"


#### SQS Rate Calendar Worker 0784 ####

enable_sqs_rate_calendar_worker_0784_alarm       = false
sqs_rate_calendar_worker_0784_queue_name         = "sqs-rate-calendar-worker-0784"
sqs_rate_calendar_worker_0784_visible_threshold            = 1200
sqs_rate_calendar_worker_0784_oldest_message_age_threshold = 500
sqs_rate_calendar_worker_0784_deleted_messages_threshold   = 5

sqs_rate_calendar_worker_0784_visible_alarm_config = {
  period              = 60
  evaluation_periods  = 5
  datapoints_to_alarm = 5
  statistic           = "Sum"
}

sqs_rate_calendar_worker_0784_oldest_alarm_config = {
  period              = 60
  evaluation_periods  = 5
  datapoints_to_alarm = 5
  statistic           = "Maximum"
}

sqs_rate_calendar_worker_0784_deleted_messages_alarm_config = {
  period              = 60
  evaluation_periods  = 5
  datapoints_to_alarm = 5
  statistic           = "Sum"
}

sqs_rate_calendar_worker_0784_visible_comparison_operator        = "GreaterThanThreshold"
sqs_rate_calendar_worker_0784_oldest_message_comparison_operator = "GreaterThanOrEqualToThreshold"
sqs_rate_calendar_worker_0784_deleted_messages_comparison_operator = "LessThanThreshold"

sqs_rate_calendar_worker_0784_visible_treat_missing_data         = "missing"
sqs_rate_calendar_worker_0784_oldest_treat_missing_data          = "notBreaching"
sqs_rate_calendar_worker_0784_deleted_messages_treat_missing_data = "missing"
sqs_rate_calendar_worker_0784_visible_messages_alarm_description  = "Triggers when visible messages exceed threshold for calendar-worker-0784"
sqs_rate_calendar_worker_0784_oldest_messages_alarm_description   = "Triggers when oldest message age exceeds threshold for calendar-worker-0784"
sqs_rate_calendar_worker_0784_deleted_messages_alarm_description  = "Triggers when deletion rate drops below threshold for calendar-worker-0784"
enable_sqs_rate_calendar_worker_0784_visible_messages_alarm  = true
enable_sqs_rate_calendar_worker_0784_oldest_messages_alarm   = true
enable_sqs_rate_calendar_worker_0784_deleted_messages_alarm  = true
sqs_rate_calendar_worker_0784_visible_messages_alarm_actions_enabled  = true
sqs_rate_calendar_worker_0784_oldest_messages_alarm_actions_enabled  = true
sqs_rate_calendar_worker_0784_deleted_messages_alarm_actions_enabled  = true



# Composite alarm for Queues 0783 and 0784

enable_sqs_composite_alarm_01 = false
sqs_composite_alarm_01_name        = "HK-sqs-rate-calendar-worker | Deletion rate 00 with messages in Queues 01"
sqs_composite_alarm_01_description = "Composite alarm"
sqs_composite_alarm_01_actions_enabled = true
sqs_composite_alarm_01_rule = <<EOT
(
(ALARM("HK-dev-us-west-2-sqs-rate-calendar-worker-0783-Queue-00-Deletion-Rate") AND ALARM("HK-dev-us-west-2-sqs-rate-calendar-worker-0783-Queue-Visible-Messages")) OR
(ALARM("HK-dev-us-west-2-sqs-rate-calendar-worker-0784-Queue-00-Deletion-Rate") AND ALARM("HK-dev-us-west-2-sqs-rate-calendar-worker-0784-Queue-Visible-Messages"))
)
EOT


enable_sqs_composite_alarm_02 = false
sqs_composite_alarm_02_name        = "HK-sqs-rate-calendar-worker | Deletion rate 00 with messages in Queues 02"
sqs_composite_alarm_02_description = "Composite alarm"
sqs_composite_alarm_02_actions_enabled = true
sqs_composite_alarm_02_rule = <<EOT
(
(ALARM("HK-dev-us-west-2-sqs-push-down-to-slave-Queue-00-Deletion-Rate") AND ALARM("HK-dev-us-west-2-sqs-push-down-to-slave-Queue-Visible-Messages")) OR
(ALARM("HK-dev-us-west-2-sqs-night-audit-Queue-00-Deletion-Rate") AND ALARM("HK-dev-us-west-2-sqs-night-audit-Queue-Visible-Messages"))
)
EOT


#### ASG v4-reports ####

v4_reports_asg_name = "v4-reports"

#asg_cpu_alarm_suffix          = "-CPU"
#asg_desired_below_alarm_suffix = "-Below"
#asg_desired_above_alarm_suffix = "-Above"

# -------------------------------
# CPU Alarm
# -------------------------------
enable_asg_v4_reports_cpu_alarm = false
v4_reports_asg_cpu_threshold    = 60

v4_reports_asg_cpu_alarm_config = {
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  statistic           = "Average"
}

v4_reports_asg_cpu_comparison_operator   = "GreaterThanThreshold"
v4_reports_asg_cpu_treat_missing_data    = "missing"
v4_reports_asg_cpu_alarm_description     = "CPU utilization alarm for ASG v4-reports"
v4_reports_asg_cpu_alarm_actions_enabled = true

# -------------------------------
# Desired Capacity Below Alarm
# -------------------------------
enable_asg_v4_reports_desired_below_alarm = false
v4_reports_asg_desired_below_threshold    = 2

v4_reports_asg_desired_below_alarm_config = {
  period              = 300
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  statistic           = "Minimum"
}

v4_reports_asg_desired_below_comparison_operator   = "LessThanThreshold"
v4_reports_asg_desired_below_treat_missing_data    = "missing"
v4_reports_asg_desired_below_alarm_description     = "Desired capacity below alarm for ASG v4-reports"
v4_reports_asg_desired_below_alarm_actions_enabled = true

# -------------------------------
# Desired Capacity Above Alarm
# -------------------------------
enable_asg_v4_reports_desired_above_alarm = false
v4_reports_asg_desired_above_threshold    = 3

v4_reports_asg_desired_above_alarm_config = {
  period              = 300
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  statistic           = "Maximum"
}

v4_reports_asg_desired_above_comparison_operator   = "GreaterThanThreshold"
v4_reports_asg_desired_above_treat_missing_data    = "missing"
v4_reports_asg_desired_above_alarm_description     = "Desired capacity above alarm for ASG v4-reports"
v4_reports_asg_desired_above_alarm_actions_enabled = true


#Alarm actions (empty list but can be populated with ARNs)

# asg_alarm_actions = ["arn:aws:sns:us-west-2:891377186976:Alarm-Notifications"]
# rds_alarm_actions = ["arn:aws:sns:us-west-2:891377186976:Alarm-Notifications"]
# sqs_alarm_actions = ["arn:aws:sns:us-west-2:891377186976:Alarm-Notifications"]
