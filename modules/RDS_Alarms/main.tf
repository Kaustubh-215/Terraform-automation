#### CPU Utilization Alarm ####
resource "aws_cloudwatch_metric_alarm" "cpu" {
  count = try(var.cpu_config.enabled, false) ? 1 : 0

  alarm_name          = var.alarm_name_cpu
  alarm_description   = try(var.cpu_config.description, "")
  comparison_operator = var.cpu_config.comparison_operator
  threshold           = var.cpu_config.threshold
  evaluation_periods  = var.cpu_config.evaluation_periods
  datapoints_to_alarm = var.cpu_config.datapoints_to_alarm
  treat_missing_data  = var.cpu_config.treat_missing_data
  actions_enabled     = var.cpu_config.actions_enabled
  alarm_actions       = var.alarm_actions

  metric_name = var.cpu_config.metric
  namespace   = var.cpu_config.namespace
  dimensions  = {
    DBClusterIdentifier = var.db_cluster_identifier
    Role                = var.role
  }
  statistic   = var.cpu_config.statistic
  period      = var.cpu_config.period

}

#### DB Connections Alarm ####
resource "aws_cloudwatch_metric_alarm" "db_connections" {
  count = try(var.db_connections_config.enabled, false) ? 1 : 0

  alarm_name          = var.alarm_name_connections
  alarm_description   = try(var.db_connections_config.description, "")
  comparison_operator = var.db_connections_config.comparison_operator
  threshold           = var.db_connections_config.threshold
  evaluation_periods  = var.db_connections_config.evaluation_periods
  datapoints_to_alarm = var.db_connections_config.datapoints_to_alarm
  treat_missing_data  = var.db_connections_config.treat_missing_data
  actions_enabled     = var.db_connections_config.actions_enabled
  alarm_actions       = var.alarm_actions

  metric_name = var.db_connections_config.metric
  namespace   = var.db_connections_config.namespace
  dimensions  = {
    DBClusterIdentifier = var.db_cluster_identifier
    Role                = var.role
  }
  statistic   = var.db_connections_config.statistic
  period      = var.db_connections_config.period

}


