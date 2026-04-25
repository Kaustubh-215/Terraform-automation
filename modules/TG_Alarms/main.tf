resource "aws_cloudwatch_metric_alarm" "unhealthy_hosts" {
  count               = try(var.unhealthy_config.enabled, false) ? 1 : 0
  alarm_name          = var.alarm_name_unhealthy
  comparison_operator = var.unhealthy_config.comparison_operator
  datapoints_to_alarm = var.unhealthy_config.datapoints_to_alarm
  evaluation_periods  = var.unhealthy_config.evaluation_periods
  metric_name         = var.unhealthy_config.metric
  namespace           = var.unhealthy_config.namespace
  period              = var.unhealthy_config.period
  statistic           = var.unhealthy_config.statistic
  threshold           = var.unhealthy_config.threshold
  alarm_description   = var.unhealthy_config.description
  actions_enabled     = var.unhealthy_config.actions_enabled
  alarm_actions       = var.alarm_actions
  treat_missing_data  = var.unhealthy_config.treat_missing_data
  dimensions = {
    TargetGroup  = var.tg_name
    LoadBalancer = var.unhealthy_config.load_balancer_name
  }
  tags = var.tags
}

resource "aws_cloudwatch_metric_alarm" "response_time" {
  count               = try(var.response_time_config.enabled, false) ? 1 : 0
  alarm_name          = var.alarm_name_response_time
  comparison_operator = var.response_time_config.comparison_operator
  datapoints_to_alarm = var.response_time_config.datapoints_to_alarm
  evaluation_periods  = var.response_time_config.evaluation_periods
  metric_name         = var.response_time_config.metric
  namespace           = var.response_time_config.namespace
  period              = var.response_time_config.period
  statistic           = var.response_time_config.statistic
  threshold           = var.response_time_config.threshold
  alarm_description   = var.response_time_config.description
  actions_enabled     = var.response_time_config.actions_enabled
  alarm_actions       = var.alarm_actions
  treat_missing_data  = var.response_time_config.treat_missing_data
  dimensions = {
    TargetGroup  = var.tg_name
    LoadBalancer = var.response_time_config.load_balancer_name
  }
  tags = var.tags
}
