resource "aws_cloudwatch_metric_alarm" "cpu" {
  count = try(var.cpu_config.enabled, false) ? 1 : 0
  alarm_name          = var.alarm_name_cpu
  comparison_operator = var.cpu_config.comparison_operator
  datapoints_to_alarm = var.cpu_config.datapoints_to_alarm
  evaluation_periods  = var.cpu_config.evaluation_periods
  metric_name         = var.cpu_config.metric
  namespace           = var.cpu_config.namespace
  period              = var.cpu_config.period
  statistic           = var.cpu_config.statistic
  threshold           = var.cpu_config.threshold
  alarm_description   = var.cpu_config.description
  actions_enabled     = var.cpu_config.actions_enabled
  alarm_actions       = var.alarm_actions
  treat_missing_data  = var.cpu_config.treat_missing_data
  dimensions = {
    AutoScalingGroupName = var.asg_name
  }
  tags = var.tags
}

resource "aws_cloudwatch_metric_alarm" "more_than" {
  count               = try(var.more_than_config.enabled, false) ? 1 : 0
  alarm_name          = var.alarm_name_more_than
  comparison_operator = var.more_than_config.comparison_operator
  datapoints_to_alarm = var.more_than_config.datapoints_to_alarm
  evaluation_periods  = var.more_than_config.evaluation_periods
  metric_name         = var.more_than_config.metric
  namespace           = var.more_than_config.namespace
  period              = var.more_than_config.period
  statistic           = var.more_than_config.statistic
  threshold           = var.more_than_config.threshold
  alarm_description   = var.more_than_config.description
  actions_enabled     = var.more_than_config.actions_enabled
  alarm_actions       = var.alarm_actions
  treat_missing_data  = var.more_than_config.treat_missing_data
  dimensions = {
    AutoScalingGroupName = var.asg_name
  }
  tags = var.tags
}

resource "aws_cloudwatch_metric_alarm" "less_than" {
  count               = try(var.less_than_config.enabled, false) ? 1 : 0
  alarm_name          = var.alarm_name_less_than
  comparison_operator = var.less_than_config.comparison_operator
  datapoints_to_alarm = var.less_than_config.datapoints_to_alarm
  evaluation_periods  = var.less_than_config.evaluation_periods
  metric_name         = var.less_than_config.metric
  namespace           = var.less_than_config.namespace
  period              = var.less_than_config.period
  statistic           = var.less_than_config.statistic
  threshold           = var.less_than_config.threshold
  alarm_description   = var.less_than_config.description
  actions_enabled     = var.less_than_config.actions_enabled
  alarm_actions       = var.alarm_actions
  treat_missing_data  = var.less_than_config.treat_missing_data
  dimensions = {
    AutoScalingGroupName = var.asg_name
  }
  tags = var.tags
}
