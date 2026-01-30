#### Common RDS CPU Alarm ####
resource "aws_cloudwatch_metric_alarm" "rds_cpu" {
  for_each = {
    for role, cfg in {
      writer = var.instance_config.writer
      reader = var.instance_config.reader
    } : role => cfg if cfg.enable_rds_cpu_alarm
  }

  alarm_name          = "${var.environment_name}-${each.value.rds_db_cluster_identifier}-${each.key}-CPU"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  statistic           = each.value.rds_cpu_alarm_config.statistic
  period              = each.value.rds_cpu_alarm_config.period
  evaluation_periods  = each.value.rds_cpu_alarm_config.evaluation_periods
  datapoints_to_alarm = each.value.rds_cpu_alarm_config.datapoints_to_alarm
  threshold           = each.value.rds_cpu_threshold
  comparison_operator = each.value.rds_cpu_comparison_operator
  treat_missing_data  = each.value.rds_cpu_treat_missing_data
  alarm_actions       = var.alarm_actions
  actions_enabled     = each.value.rds_cpu_alarm_actions_enabled
  alarm_description   = each.value.rds_cpu_alarm_description

  dimensions = {
    DBClusterIdentifier = each.value.rds_db_cluster_identifier
    Role                = each.value.rds_role
  }

  tags = var.tags
}


resource "aws_cloudwatch_metric_alarm" "rds_connection" {
  for_each = {
    for role, cfg in {
      writer = var.instance_config.writer
      reader = var.instance_config.reader
    } : role => cfg if cfg.enable_rds_connection_alarm
  }

  alarm_name          = "${var.environment_name}-${each.value.rds_db_cluster_identifier}-${each.key}-DB-Connections"
  metric_name         = "DatabaseConnections"
  namespace           = "AWS/RDS"
  statistic           = each.value.rds_connection_alarm_config.statistic
  period              = each.value.rds_connection_alarm_config.period
  evaluation_periods  = each.value.rds_connection_alarm_config.evaluation_periods
  datapoints_to_alarm = each.value.rds_connection_alarm_config.datapoints_to_alarm
  threshold           = each.value.rds_connection_threshold
  comparison_operator = each.value.rds_connection_comparison_operator
  treat_missing_data  = each.value.rds_connection_treat_missing_data
  alarm_actions       = var.alarm_actions
  actions_enabled     = each.value.rds_connection_alarm_actions_enabled
  alarm_description   = each.value.rds_connection_alarm_description

  dimensions = {
    DBClusterIdentifier = each.value.rds_db_cluster_identifier
    Role                = each.value.rds_role
  }

  tags = var.tags
}
