region           = "us-east-1"
aws_profile      = "default"
environment_name = "hk-dev"

# Common alarm configs applied to all queues unless overridden
common_sqs_metric_config = {
  visible = {
    enabled             = false
    metric              = "ApproximateNumberOfMessagesVisible"
    namespace           = "AWS/SQS"
    threshold           = 100
    period              = 120
    evaluation_periods  = 1
    datapoints_to_alarm = 1
    statistic           = "Average"
    comparison_operator = "GreaterThanOrEqualToThreshold"
    treat_missing_data  = "missing"
    actions_enabled     = false
    description         = "Default visible messages alarm"
  }
  deleted = {
    enabled             = false
    metric              = "NumberOfMessagesDeleted"
    namespace           = "AWS/SQS"
    threshold           = 1
    period              = 60
    evaluation_periods  = 1
    datapoints_to_alarm = 1
    statistic           = "Sum"
    comparison_operator = "GreaterThanOrEqualToThreshold"
    treat_missing_data  = "missing"
    actions_enabled     = false
    description         = "Default deleted messages alarm"
  }
  oldest = {
    enabled             = false
    metric              = "ApproximateAgeOfOldestMessage"
    namespace           = "AWS/SQS"
    threshold           = 600
    period              = 60
    evaluation_periods  = 1
    datapoints_to_alarm = 1
    statistic           = "Maximum"
    comparison_operator = "GreaterThanOrEqualToThreshold"
    treat_missing_data  = "missing"
    actions_enabled     = false
    description         = "Default oldest message age alarm"
  }
}

common_sqs_math_config = {
  enabled     = false
  expression  = "IF((m1 > 1) + (m2 < 1) >= 2, 1, 0)"
  label       = "Math-EXP"
  description = "Default math alarm: backlog high + deletions low"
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
    actions_enabled     = false
  }
}

# Queues that use common config
common_sqs_queue_names = ["hk-dev-us-east-1-sqs-rate-calendar-worker-02","hk-dev-us-east-1-sqs-rate-calendar-worker-03",
"hk-dev-us-east-1-sqs-rate-calendar-worker-04","hk-sqs-push-down-to-slave","hk-dev-us-east-1-rate-calendar-worker-ENSCN001",
"hk-dev-us-east-1-rate-calendar-worker-DESCHO005","hk-dev-us-east-1-rate-calendar-worker-ENBRH013","hk-dev-us-east-1-rate-calendar-worker-ENBSL009"]


# Special queues with overrides
sqs_queues = {
  hk-sqs-rate-calendar-worker-01 = {
    queue_name   = "hk-sqs-rate-calendar-worker-01"
    alarm_prefix = "hk-dev-us-east-1-sqs-rate-calendar-worker-01"

    visible_override = {
      enabled             = false
      threshold           = 200
      period              = 60
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = false
      description         = "Custom visible alarm for worker-01"
    }

    oldest_override = {
      enabled             = false
      threshold           = 1200
      period              = 60
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Maximum"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = false
      description         = "Custom oldest alarm for worker-01"
    }
  }

  hk-shr-rates-out = {
    queue_name   = "hk-shr-rates-out"
    alarm_prefix = "hk-dev-us-east-1-shr-rates-out"

    visible_override = {
      enabled             = false
      threshold           = 200
      namespace 	  = "AWS/SQS"
      metric              = "ApproximateNumberOfMessagesVisible"
      period              = 60
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = false
      description         = "Custom visible alarm for shr-rates-out"
    }

    oldest_override = {
      enabled             = false
      threshold           = 1200
      namespace 	  = "AWS/SQS"
      metric              = "ApproximateAgeOfOldestMessage"
      period              = 60
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Maximum"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = false
      description         = "Custom oldest alarm for shr-rates-out"
    }
  }

  night_audit = {
    queue_name   = "hkdev-sqs-night-audit"
    alarm_prefix = "hk-dev-us-east-1-sqs-night-audit"

    math_override = {
      enabled     = true
      expression  = "IF((m1 > 1) + (m2 < 1) >= 2, 1, 0)"
      label       = "night audit"
      description = "Please check night audit queue"
      metrics = {
        m1 = {
          id        = "m1"
          metric    = "ApproximateNumberOfMessagesVisible"
          namespace = "AWS/SQS"
          stat      = "Average"
          period    = 120
        }
        m2 = {
          id        = "m2"
          metric    = "NumberOfMessagesDeleted"
          namespace = "AWS/SQS"
          stat      = "Sum"
          period    = 120
        }
      }
      config = {
        period              = 60
        evaluation_periods  = 2
        datapoints_to_alarm = 2
        comparison_operator = "GreaterThanOrEqualToThreshold"
        threshold           = 1
        treat_missing_data  = "breaching"
        actions_enabled     = true
      }
    }
  }

  hk-dev-crs-rate-out = {
    queue_name   = "HK-DEV-CRS-RATE-OUT"
    alarm_prefix = "hk-dev-us-east-1-crs-rate-out"

    math_override = {
      enabled     = false
      expression  = "IF((m1 > 500) + (m2 < 2) >= 2, 1, 0)"
      label       = "crs rate out"
      description = "Custom math alarm for crs-rate-out"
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
        evaluation_periods  = 20
        datapoints_to_alarm = 20
        comparison_operator = "GreaterThanOrEqualToThreshold"
        threshold           = 1
        treat_missing_data  = "breaching"
        actions_enabled     = false
      }
    }
  }
}



# Common alarm configs applied to all RDS instances unless overridden
common_rds_metric_config = {
  cpu_utilization = {
    enabled             = false
    metric              = "CPUUtilization"
    namespace           = "AWS/RDS"
    threshold           = 80
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
    comparison_operator = "GreaterThanOrEqualToThreshold"
    treat_missing_data  = "missing"
    actions_enabled     = true
    description         = "Default CPU utilization alarm"
  }
  db_connections = {
    enabled             = false
    metric              = "DatabaseConnections"
    namespace           = "AWS/RDS"
    threshold           = 1000
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
    comparison_operator = "GreaterThanOrEqualToThreshold"
    treat_missing_data  = "missing"
    actions_enabled     = true
    description         = "Default DB connections alarm"
  }
}


# RDS instances that use common config
common_rds_cluster_names =[
"hkdev-master"]

##### Special RDS instances with overrides #####

rds_instances = {
  "hkdev-us-east-1-props-02" = {
    instance_id = "hkdev-us-east-1-props-02-writer"
    alarm_prefix = "hkdev-us-east-1-props-02-writer"
    db_cluster_identifier = "hkdev-us-east-1-props-02"
    role                  = "WRITER"
    cpu_override = {
      enabled             = false
      metric              = "CPUUtilization"
      namespace           = "AWS/RDS"
      threshold           = 90
      period              = 300
      evaluation_periods  = 2
      datapoints_to_alarm = 2
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = false
      description         = "Custom CPU alarm for writer"
    }

    db_connections_override = {
      enabled             = false
      metric              = "CPUUtilization"
      namespace           = "AWS/RDS"
      threshold           = 1200
      period              = 300
      evaluation_periods  = 2
      datapoints_to_alarm = 2
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = true
      description         = "Custom DB connections alarm for writer"
    }
  }

  "hkdev-us-east-1-props-02-reader" = {
    instance_id  = "hkdev-us-east-1-props-02-reader"
    alarm_prefix = "hkdev-us-east-1-props-02-reader"
    db_cluster_identifier = "hkdev-us-east-1-props-02" 
    role                  = "READER"   
    cpu_override = {
      enabled             = false
      metric              = "CPUUtilization"  
      namespace           = "AWS/RDS" 
      threshold           = 85
      period              = 300
      evaluation_periods  = 2
      datapoints_to_alarm = 2
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = true
      description         = "Custom CPU alarm for reader"
    }

    db_connections_override = {
      enabled             = false
      metric              = "CPUUtilization"                
      namespace           = "AWS/RDS"
      threshold           = 800
      period              = 300
      evaluation_periods  = 2
      datapoints_to_alarm = 2
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = true
      description         = "Custom DB connections alarm for reader"
    }
  }

}

# Common alarm configs applied to all ASGs unless overridden
common_asg_metric_config = {
  cpu_utilization = {
    enabled             = true
    metric              = "CPUUtilization"
    namespace           = "AWS/EC2"
    threshold           = 75
    period              = 300
    evaluation_periods  = 2
    datapoints_to_alarm = 2
    statistic           = "Average"
    comparison_operator = "GreaterThanOrEqualToThreshold"
    treat_missing_data  = "missing"
    actions_enabled     = true
    description         = "Default ASG CPU utilization alarm"
  }
  more_than_desired = {
    enabled             = true
    metric              = "GroupInServiceInstances"
    namespace           = "AWS/AutoScaling"
    threshold           = 5
    period              = 300
    evaluation_periods  = 1
    datapoints_to_alarm = 1
    statistic           = "Maximum"
    comparison_operator = "GreaterThanThreshold"
    treat_missing_data  = "breaching"
    actions_enabled     = true
    description         = "Default ASG more than desired instances alarm"
  }
  less_than_desired = {
    enabled             = true
    metric              = "GroupInServiceInstances"
    namespace           = "AWS/AutoScaling"
    threshold           = 2
    period              = 300
    evaluation_periods  = 1
    datapoints_to_alarm = 1
    statistic           = "Minimum"
    comparison_operator = "LessThanThreshold"
    treat_missing_data  = "breaching"
    actions_enabled     = true
    description         = "Default ASG less than desired instances alarm"
  }
}

# Common ASGs (no overrides)
common_asg_names = [
  "hk-reports",
  "hk-reports-v4"
]

# Special ASGs with overrides
asg_instances = {
  "thirdparty" = {
    asg_name     = "thirdparty"
    alarm_prefix = "hk-dev-us-east-1-thirdparty"

    cpu_override = {
      enabled             = true
      metric              = "CPUUtilization"
      namespace           = "AWS/EC2"
      threshold           = 85
      period              = 300
      evaluation_periods  = 2
      datapoints_to_alarm = 2
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = true
      description         = "Custom CPU alarm for thirdparty ASG"
    }

    more_than_override = {
      enabled             = true
      metric              = "GroupInServiceInstances"
      namespace           = "AWS/AutoScaling"
      threshold           = 6
      period              = 300
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Maximum"
      comparison_operator = "GreaterThanThreshold"
      treat_missing_data  = "breaching"
      actions_enabled     = true
      description         = "Custom more-than-desired alarm for thirdparty ASG"
    }

    less_than_override = {
      enabled             = false
      metric              = "GroupInServiceInstances"
      namespace           = "AWS/AutoScaling"
      threshold           = 1
      period              = 300
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Minimum"
      comparison_operator = "LessThanThreshold"
      treat_missing_data  = "breaching"
      actions_enabled     = true
      description         = "Custom less-than-desired alarm for thirdparty ASG"
    }
  }

  "interfaces" = {
    asg_name     = "interfaces"
    alarm_prefix = "hk-dev-us-east-1-interfaces"

    cpu_override = {
      enabled             = true
      metric              = "CPUUtilization"
      namespace           = "AWS/EC2"
      threshold           = 80
      period              = 300
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = true
      description         = "Custom CPU alarm for interfaces ASG"
    }

    more_than_override = {
     enabled             = false
     metric              = "GroupInServiceInstances"
     namespace           = "AWS/AutoScaling"
     threshold           = 0
     period              = 300
     evaluation_periods  = 1
     datapoints_to_alarm = 1
     statistic           = "Maximum"
     comparison_operator = "GreaterThanThreshold"
     treat_missing_data  = "missing"
     actions_enabled     = false
     description         = "Disabled more-than-desired alarm for interfaces ASG"

    }

    less_than_override = {
      enabled             = false
      metric              = "GroupInServiceInstances"
      namespace           = "AWS/AutoScaling"
      threshold           = 2
      period              = 300
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Minimum"
      comparison_operator = "LessThanThreshold"
      treat_missing_data  = "breaching"
      actions_enabled     = false
      description         = "Custom less-than-desired alarm for interfaces ASG"
    }
  }
}


##############################################
# Common TG names (no overrides)
##############################################
common_tg_names = [
  "v4-core",
  "v4-reports"
]

##############################################
# Common TG metric configs
##############################################
common_tg_metric_config = {
  unhealthy_hosts = {
    enabled             = true
    metric              = "UnHealthyHostCount"
    namespace           = "AWS/ApplicationELB"
    threshold           = 1
    period              = 60
    evaluation_periods  = 1
    datapoints_to_alarm = 1
    statistic           = "Average"
    comparison_operator = "GreaterThanOrEqualToThreshold"
    treat_missing_data  = "missing"
    actions_enabled     = true
    description         = "Default TG unhealthy hosts alarm"
    load_balancer_name  = "hk-dev-elb"
  }

  response_time = {
    enabled             = true
    metric              = "TargetResponseTime"
    namespace           = "AWS/ApplicationELB"
    threshold           = 500
    period              = 60
    evaluation_periods  = 1
    datapoints_to_alarm = 1
    statistic           = "Average"
    comparison_operator = "GreaterThanOrEqualToThreshold"
    treat_missing_data  = "missing"
    actions_enabled     = true
    description         = "Default TG response time alarm"
    load_balancer_name  = "hk-dev-elb"
  }
}

##############################################
# Special TG instances with overrides
##############################################
tg_instances = {
  "thirdparty" = {
    tg_name      = "thirdparty"
    alarm_prefix = "hk-dev-us-east-1-thirdparty"

    unhealthy_override = {
      enabled             = true
      metric              = "UnHealthyHostCount"
      namespace           = "AWS/ApplicationELB"
      threshold           = 2
      period              = 60
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = true
      description         = "Custom TG unhealthy hosts alarm for thirdparty"
      load_balancer_name  = "thirdparty-elb"
    }

    response_time_override = {
      enabled             = true
      metric              = "TargetResponseTime"
      namespace           = "AWS/ApplicationELB"
      threshold           = 300
      period              = 60
      evaluation_periods  = 1
      datapoints_to_alarm = 1
      statistic           = "Average"
      comparison_operator = "GreaterThanOrEqualToThreshold"
      treat_missing_data  = "missing"
      actions_enabled     = true
      description         = "Custom TG response time alarm for thirdparty"
      load_balancer_name  = "thirdparty-elb"
    }
  }
}

#### Alarms Actions ####
sqs_alarm_actions = ["arn:aws:sns:us-east-1:918008600841:hkdev-sns-rds-alerts"]
#rds_alarm_actions = ["arn:aws:sns:us-east-1:918008600841:hkdev-sns-rds-alerts"]
asg_alarm_actions = ["arn:aws:sns:us-east-1:918008600841:hkdev-sns-rds-alerts"]
tg_alarm_actions  = ["arn:aws:sns:us-east-1:918008600841:hkdev-sns-rds-alerts"]
