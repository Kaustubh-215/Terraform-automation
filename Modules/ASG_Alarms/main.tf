#### ASG CPU Alarm ####
resource "aws_cloudwatch_metric_alarm" "asg_cpu" {
  count = var.asg_config.enable_cpu_alarm ? 1 : 0

  alarm_name          = "${var.environment_name}-${var.asg_config.asg_name}-CPU"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  statistic           = var.asg_config.cpu_alarm_config.statistic
  period              = var.asg_config.cpu_alarm_config.period
  evaluation_periods  = var.asg_config.cpu_alarm_config.evaluation_periods
  datapoints_to_alarm = var.asg_config.cpu_alarm_config.datapoints_to_alarm
  threshold           = var.asg_config.cpu_threshold
  comparison_operator = var.asg_config.cpu_comparison_operator
  treat_missing_data  = var.asg_config.cpu_treat_missing_data
  alarm_actions       = var.alarm_actions
  actions_enabled     = var.asg_config.cpu_alarm_actions_enabled
  alarm_description   = var.asg_config.cpu_alarm_description

  dimensions = {
    AutoScalingGroupName = var.asg_config.asg_name
  }

  tags = var.tags
}

#### ASG More Than Desired Count Alarm ####
resource "aws_cloudwatch_metric_alarm" "asg_more_than_desired" {
  count = var.asg_config.enable_more_than_desired_alarm ? 1 : 0

  alarm_name          = "${var.environment_name}-${var.asg_config.asg_name}-MoreThanDesired"
  metric_name         = "GroupInServiceInstances"
  namespace           = "AWS/AutoScaling"
  statistic           = var.asg_config.more_than_desired_alarm_config.statistic
  period              = var.asg_config.more_than_desired_alarm_config.period
  evaluation_periods  = var.asg_config.more_than_desired_alarm_config.evaluation_periods
  datapoints_to_alarm = var.asg_config.more_than_desired_alarm_config.datapoints_to_alarm
  threshold           = var.asg_config.more_than_desired_threshold
  comparison_operator = var.asg_config.more_than_desired_comparison_operator
  treat_missing_data  = var.asg_config.more_than_desired_treat_missing_data
  alarm_actions       = var.alarm_actions
  actions_enabled     = var.asg_config.more_than_desired_alarm_actions_enabled
  alarm_description   = var.asg_config.more_than_desired_alarm_description

  dimensions = {
    AutoScalingGroupName = var.asg_config.asg_name
  }

  tags = var.tags
}

#### ASG Less Than Desired Count Alarm ####
resource "aws_cloudwatch_metric_alarm" "asg_less_than_desired" {
  count = var.asg_config.enable_less_than_desired_alarm ? 1 : 0

  alarm_name          = "${var.environment_name}-${var.asg_config.asg_name}-LessThanDesired"
  metric_name         = "GroupInServiceInstances"
  namespace           = "AWS/AutoScaling"
  statistic           = var.asg_config.less_than_desired_alarm_config.statistic
  period              = var.asg_config.less_than_desired_alarm_config.period
  evaluation_periods  = var.asg_config.less_than_desired_alarm_config.evaluation_periods
  datapoints_to_alarm = var.asg_config.less_than_desired_alarm_config.datapoints_to_alarm
  threshold           = var.asg_config.less_than_desired_threshold
  comparison_operator = var.asg_config.less_than_desired_comparison_operator
  treat_missing_data  = var.asg_config.less_than_desired_treat_missing_data
  alarm_actions       = var.alarm_actions
  actions_enabled     = var.asg_config.less_than_desired_alarm_actions_enabled
  alarm_description   = var.asg_config.less_than_desired_alarm_description

  dimensions = {
    AutoScalingGroupName = var.asg_config.asg_name
  }

  tags = var.tags
}
