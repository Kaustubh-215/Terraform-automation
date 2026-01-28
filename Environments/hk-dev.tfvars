region      = "us-east-1"
aws_profile = "default"
environment_name = "hk-dev"

sqs_queues = {
  night_audit = {
    queue_name   = "hk-sqs-night-audit"
    alarm_prefix = "hk-dev-us-east-1-sqs-night-audit"

    math = {
      enabled     = true
      expression  = "IF((m1 > 1) + (m2 < 1) >= 2, 1, 0)"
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

  pms_guest_deduplication = {
    queue_name   = "hk-bwh-usw2-pms-guest-deduplication-queue"
    alarm_prefix = "hk-bwh-usw2-pms-guest-deduplication"

    math = {
      enabled    = true
      expression = "IF((m1 > 1) + (m2 < 1) >= 2, 1, 0)"
      label      = "Expression 03"
      description = "Triggers when backlog is high and deletions are low for guest deduplication queue"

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
