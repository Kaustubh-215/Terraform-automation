resource "aws_cloudwatch_metric_alarm" "asg_cpu" {
  count = var.type == "asg_cpu" && var.asg_cpu_threshold != null && var.enable_asg_cpu_alarm ? 1 : 0 

  alarm_name          = "${var.alarm_prefix}${var.asg_cpu_alarm_suffix}"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/AutoScaling"
  statistic           = var.asg_cpu_alarm_config.statistic
  period              = var.asg_cpu_alarm_config.period
  evaluation_periods  = var.asg_cpu_alarm_config.evaluation_periods
  datapoints_to_alarm = var.asg_cpu_alarm_config.datapoints_to_alarm
  threshold           = var.asg_cpu_threshold
  comparison_operator = var.asg_cpu_comparison_operator
  treat_missing_data  = var.asg_cpu_treat_missing_data
  alarm_actions       = var.alarm_actions
  alarm_description   = var.asg_cpu_alarm_description
  actions_enabled = var.asg_cpu_alarm_actions_enabled

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }
}

resource "aws_cloudwatch_metric_alarm" "asg_desired_below" {
  count = var.type == "asg_desired_below" && var.asg_desired_below_threshold != null && var.enable_asg_desired_below_alarm ? 1 : 0

  alarm_name          = "${var.alarm_prefix}${var.asg_desired_below_alarm_suffix}"
  metric_name         = "GroupInServiceCapacity"
  namespace           = "AWS/AutoScaling"
  statistic           = var.asg_desired_below_alarm_config.statistic
  period              = var.asg_desired_below_alarm_config.period
  evaluation_periods  = var.asg_desired_below_alarm_config.evaluation_periods
  datapoints_to_alarm = var.asg_desired_below_alarm_config.datapoints_to_alarm
  threshold           = var.asg_desired_below_threshold
  comparison_operator = var.asg_desired_below_comparison_operator
  treat_missing_data  = var.asg_desired_below_treat_missing_data
  alarm_actions       = var.alarm_actions
  alarm_description = var.asg_desired_below_alarm_description
  actions_enabled = var.asg_desired_below_alarm_actions_enabled

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }
}

resource "aws_cloudwatch_metric_alarm" "asg_desired_above" {
  count = var.type == "asg_desired_above" && var.asg_desired_above_threshold != null && var.enable_asg_desired_above_alarm ? 1 : 0

  alarm_name          = "${var.alarm_prefix}${var.asg_desired_above_alarm_suffix}"
  metric_name         = "GroupInServiceCapacity"
  namespace           = "AWS/AutoScaling"
  statistic           = var.asg_desired_above_alarm_config.statistic
  period              = var.asg_desired_above_alarm_config.period
  evaluation_periods  = var.asg_desired_above_alarm_config.evaluation_periods
  datapoints_to_alarm = var.asg_desired_above_alarm_config.datapoints_to_alarm
  threshold           = var.asg_desired_above_threshold
  comparison_operator = var.asg_desired_above_comparison_operator
  treat_missing_data  = var.asg_desired_above_treat_missing_data
  alarm_actions       = var.alarm_actions
  alarm_description = var.asg_desired_above_alarm_description
  actions_enabled = var.asg_desired_above_alarm_actions_enabled

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }
}
