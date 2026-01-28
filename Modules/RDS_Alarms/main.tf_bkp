resource "aws_cloudwatch_metric_alarm" "rds_cpu" {
  count = var.type == "rds" && var.rds_cpu_threshold != null && var.enable_rds_cpu_alarm ? 1 : 0
  alarm_name          = "${var.alarm_prefix}${var.rds_cpu_alarm_suffix}"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  statistic           = var.rds_cpu_alarm_config.statistic
  period              = var.rds_cpu_alarm_config.period
  evaluation_periods  = var.rds_cpu_alarm_config.evaluation_periods
  datapoints_to_alarm = var.rds_cpu_alarm_config.datapoints_to_alarm
  threshold           = var.rds_cpu_threshold
  comparison_operator = var.rds_cpu_comparison_operator
  treat_missing_data  = var.rds_cpu_treat_missing_data
  alarm_actions       = var.alarm_actions
  actions_enabled     = var.rds_cpu_alarm_actions_enabled  
  alarm_description   = var.rds_cpu_alarm_description
  dimensions = {
    DBClusterIdentifier = var.rds_db_cluster_identifier
    Role                = var.rds_role
  }
}
resource "aws_cloudwatch_metric_alarm" "rds_connection" {
  count = var.type == "rds" && var.rds_connection_threshold != null && var.enable_rds_connection_alarm ? 1 : 0
  alarm_name          = "${var.alarm_prefix}${var.rds_connection_alarm_suffix}"
  metric_name         = "DatabaseConnections"
  namespace           = "AWS/RDS"
  statistic           = var.rds_connection_alarm_config.statistic
  period              = var.rds_connection_alarm_config.period
  evaluation_periods  = var.rds_connection_alarm_config.evaluation_periods
  datapoints_to_alarm = var.rds_connection_alarm_config.datapoints_to_alarm
  threshold           = var.rds_connection_threshold
  comparison_operator = var.rds_connection_comparison_operator
  treat_missing_data  = var.rds_connection_treat_missing_data
  alarm_actions       = var.alarm_actions
  actions_enabled     = var.rds_connection_alarm_actions_enabled
  alarm_description   = var.rds_connection_alarm_description
  dimensions = {
    DBClusterIdentifier = var.rds_db_cluster_identifier
    Role                = var.rds_role
  }
}
