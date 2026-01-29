region      = "us-east-1"
aws_profile = "default"
environment_name = "hk-dev"



west_instance = {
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
      enable_rds_cpu_alarm              = true     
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
      enable_rds_cpu_alarm              = true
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
      expression  = "IF((m1 > 300) + (m2 < 1) >= 2, 1, 0)"
      label       = "Expression 01"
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
      expression = "IF((m1 > 1) + (m2 < 1) >= 2, 1, 0)"
      label      = "Expression 02"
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


sqs_alarm_actions = ["arn:aws:sns:us-east-1:123456789012:Alarm-Notifications"]
rds_alarm_actions = ["arn:aws:sns:us-east-1:123456789012:Alarm-Notifications"]
