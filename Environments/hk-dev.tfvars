region      = "us-east-1"
aws_profile = "default"
environment_name = "hk-dev"



rds_clusters = {
  West_instance_01 = {
    writer = {
      rds_role                  = "WRITER"
      rds_db_cluster_identifier = "West_instance_01"
      rds_cpu_threshold         = 70
      rds_cpu_alarm_config = {
        period              = 300
        evaluation_periods  = 2
        datapoints_to_alarm = 2
        statistic           = "Average"
      }
      rds_cpu_treat_missing_data        = "missing"
      rds_cpu_comparison_operator       = "GreaterThanOrEqualToThreshold"
      rds_cpu_alarm_description         = "CPU alarm for West_instance_01 writer"
      enable_rds_cpu_alarm              = false     
      rds_cpu_alarm_actions_enabled     = true

      rds_connection_threshold          = 1700
      rds_connection_alarm_config = {
        period              = 300
        evaluation_periods  = 2
        datapoints_to_alarm = 2
        statistic           = "Average"
      }
      rds_connection_treat_missing_data = "notBreaching"
      rds_connection_comparison_operator= "GreaterThanOrEqualToThreshold"
      rds_connection_alarm_description  = "Connection alarm for West_instance_01 writer"
      enable_rds_connection_alarm       = false
      rds_connection_alarm_actions_enabled = true
    }


reader = {
      rds_role                  = "READER"
      rds_db_cluster_identifier = "West_instance_01"
      rds_cpu_threshold         = 60
      rds_cpu_alarm_config = {
        period              = 300
        evaluation_periods  = 2
        datapoints_to_alarm = 2
        statistic           = "Average"
      }
      rds_cpu_treat_missing_data        = "missing"
      rds_cpu_comparison_operator       = "GreaterThanThreshold"
      rds_cpu_alarm_description         = "CPU alarm for West_instance_01 reader"
      enable_rds_cpu_alarm              = false
      rds_cpu_alarm_actions_enabled     = true

      rds_connection_threshold          = 1600
      rds_connection_alarm_config = {
        period              = 300
        evaluation_periods  = 2
        datapoints_to_alarm = 2
        statistic           = "Average"
      }
      rds_connection_treat_missing_data = "notBreaching"
      rds_connection_comparison_operator= "GreaterThanThreshold"
      rds_connection_alarm_description  = "Connection alarm for West_instance_01 reader"
      enable_rds_connection_alarm       = false
      rds_connection_alarm_actions_enabled = true
    }
  }
}


hkdev-master = {
    writer = {
      rds_role                  = "WRITER"
      rds_db_cluster_identifier = "hkdev-master"
      rds_cpu_threshold         = 55
      rds_cpu_alarm_config = {
        period              = 180
        evaluation_periods  = 2
        datapoints_to_alarm = 2
        statistic           = "Average"
      }
      rds_cpu_treat_missing_data        = "missing"
      rds_cpu_comparison_operator       = "GreaterThanOrEqualToThreshold"
      rds_cpu_alarm_description         = "CPU alarm for West_instance_01 writer"
      enable_rds_cpu_alarm              = false     
      rds_cpu_alarm_actions_enabled     = true

      rds_connection_threshold          = 1700
      rds_connection_alarm_config = {
        period              = 300
        evaluation_periods  = 2
        datapoints_to_alarm = 2
        statistic           = "Average"
      }
      rds_connection_treat_missing_data = "notBreaching"
      rds_connection_comparison_operator= "GreaterThanOrEqualToThreshold"
      rds_connection_alarm_description  = "Connection alarm for West_instance_01 writer"
      enable_rds_connection_alarm       = false
      rds_connection_alarm_actions_enabled = true
    }


reader = {
      rds_role                  = "READER"
      rds_db_cluster_identifier = "hkdev-master"
      rds_cpu_threshold         = 65
      rds_cpu_alarm_config = {
        period              = 300
        evaluation_periods  = 2
        datapoints_to_alarm = 2
        statistic           = "Average"
      }
      rds_cpu_treat_missing_data        = "missing"
      rds_cpu_comparison_operator       = "GreaterThanThreshold"
      rds_cpu_alarm_description         = "CPU alarm for West_instance_01 reader"
      enable_rds_cpu_alarm              = false
      rds_cpu_alarm_actions_enabled     = true

      rds_connection_threshold          = 1600
      rds_connection_alarm_config = {
        period              = 300
        evaluation_periods  = 2
        datapoints_to_alarm = 2
        statistic           = "Average"
      }
      rds_connection_treat_missing_data = "notBreaching"
      rds_connection_comparison_operator= "GreaterThanThreshold"
      rds_connection_alarm_description  = "Connection alarm for West_instance_01 reader"
      enable_rds_connection_alarm       = false
      rds_connection_alarm_actions_enabled = true
    }
  }
}

sqs_queues = {
  night_audit = {
    queue_name   = "hk-sqs-night-audit"
    alarm_prefix = "hk-dev-us-east-1-sqs-night-audit"

    math = {
      enabled     = true
      expression  = "IF((m1 > 400) + (m2 < 1) >= 2, 1, 0)"
      label       = "night audit"
      description = "Triggers when visible backlog high and deletion low"
      metrics = {
        m1 = {
          id        = "m1"
          metric    = "ApproximateNumberOfMessagesVisible"
          namespace = "AWS/SQS"
          stat      = "Average"
          period    = 60
        }
        m2 = {
          id        = "m2"
          metric    = "NumberOfMessagesDeleted"
          namespace = "AWS/SQS"
          stat      = "Sum"
          period    = 60
        }
      }
      config = {
        period              = 60
        evaluation_periods  = 30
        datapoints_to_alarm = 30
        comparison_operator = "GreaterThanOrEqualToThreshold"
        threshold           = 1
        treat_missing_data  = "breaching"
        actions_enabled     = true
      }
    }
  }

  HK_PUSH_DOWN_TO_SLAVE = {
    queue_name   = "HK_PUSH_DOWN_TO_SLAVE"
    alarm_prefix = "hk-dev-us-east-1-sqs-push-down-to-slave"

    math = {
      enabled    = true
      expression = "IF((m1 > 400) + (m2 < 1) >= 2, 1, 0)"
      label      = "push-down-to-slave"
      description = "Triggers when visible backlog is high and deletions are low for push-down-to-slave queue"

      metrics = {
        m1 = {
          id        = "m1"
          metric    = "ApproximateNumberOfMessagesVisible"
          namespace = "AWS/SQS"
          stat      = "Average"
          period    = 60
        }
        m2 = {
          id        = "m2"
          metric    = "NumberOfMessagesDeleted"
          namespace = "AWS/SQS"
          stat      = "Sum"
          period    = 60
        }
      }

      config = {
        period              = 60
        evaluation_periods  = 30
        datapoints_to_alarm = 30
        comparison_operator = "GreaterThanOrEqualToThreshold"
        threshold           = 1
        treat_missing_data  = "breaching"
        actions_enabled     = true
      }
    }
  }
}


#### ASG Groups ####

asg_groups = {
  v4_reports = {
    asg_name = "v4_reports"

    # CPU Alarm
    cpu_threshold = 50
    cpu_alarm_config = {
      period              = 300
      evaluation_periods  = 2
      datapoints_to_alarm = 2
      statistic           = "Average"
    }
    cpu_comparison_operator   = "GreaterThanOrEqualToThreshold"
    cpu_treat_missing_data    = "missing"
    cpu_alarm_description     = "CPU utilization alarm for v4_reports ASG"
    enable_cpu_alarm          = true
    cpu_alarm_actions_enabled = true

    # More Than Desired Count Alarm
    more_than_desired_threshold = 3
    more_than_desired_alarm_config = {
      period              = 300
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Average"
    }
    more_than_desired_comparison_operator   = "GreaterThanThreshold"
    more_than_desired_treat_missing_data    = "breaching"
    more_than_desired_alarm_description     = "ASG v4_reports has more instances than desired"
    enable_more_than_desired_alarm          = true
    more_than_desired_alarm_actions_enabled = true

    # Less Than Desired Count Alarm
    less_than_desired_threshold = 2
    less_than_desired_alarm_config = {
      period              = 300
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Average"
    }
    less_than_desired_comparison_operator   = "LessThanThreshold"
    less_than_desired_treat_missing_data    = "breaching"
    less_than_desired_alarm_description     = "ASG v4_reports has fewer instances than desired"
    enable_less_than_desired_alarm          = true
    less_than_desired_alarm_actions_enabled = true
  }
}

sqs_alarm_actions = ["arn:aws:sns:us-east-1:123456789012:Alarm-Notifications"]
rds_alarm_actions = ["arn:aws:sns:us-east-1:123456789012:Alarm-Notifications"]
asg_alarm_actions = ["arn:aws:sns:us-east-1:123456789012:Alarm-Notifications"]
