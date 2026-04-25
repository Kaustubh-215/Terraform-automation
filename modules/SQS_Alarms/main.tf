##############################################
# Visible Messages Alarm
##############################################
resource "aws_cloudwatch_metric_alarm" "visible" {
  count = try(var.visible_config.enabled, false) ? 1 : 0

  alarm_name          = var.alarm_name_visible
  alarm_description   = try(var.visible_config.description, "")
  comparison_operator = var.visible_config.comparison_operator
  threshold           = var.visible_config.threshold
  evaluation_periods  = var.visible_config.evaluation_periods
  datapoints_to_alarm = var.visible_config.datapoints_to_alarm
  treat_missing_data  = var.visible_config.treat_missing_data
  actions_enabled     = var.visible_config.actions_enabled
  alarm_actions       = var.alarm_actions

  metric_name = var.visible_config.metric
  namespace   = var.visible_config.namespace
  dimensions  = { QueueName = var.queue_name }
  statistic        = var.visible_config.statistic
  period      = var.visible_config.period

}

##############################################
# Deleted Messages Alarm
##############################################
resource "aws_cloudwatch_metric_alarm" "deleted" {
  count = try(var.deleted_config.enabled, false) ? 1 : 0

  alarm_name          = var.alarm_name_deleted
  alarm_description   = try(var.deleted_config.description, "")
  comparison_operator = var.deleted_config.comparison_operator
  threshold           = var.deleted_config.threshold
  evaluation_periods  = var.deleted_config.evaluation_periods
  datapoints_to_alarm = var.deleted_config.datapoints_to_alarm
  treat_missing_data  = var.deleted_config.treat_missing_data
  actions_enabled     = var.deleted_config.actions_enabled
  alarm_actions       = var.alarm_actions

  metric_name = var.deleted_config.metric
  namespace   = var.deleted_config.namespace
  dimensions  = { QueueName = var.queue_name }
  statistic    = var.deleted_config.statistic
  period      = var.deleted_config.period

}

##############################################
# Oldest Message Age Alarm
##############################################
resource "aws_cloudwatch_metric_alarm" "oldest" {
  count = try(var.oldest_config.enabled, false) ? 1 : 0

  alarm_name          = var.alarm_name_oldest
  alarm_description   = try(var.oldest_config.description, "")
  comparison_operator = var.oldest_config.comparison_operator
  threshold           = var.oldest_config.threshold
  evaluation_periods  = var.oldest_config.evaluation_periods
  datapoints_to_alarm = var.oldest_config.datapoints_to_alarm
  treat_missing_data  = var.oldest_config.treat_missing_data
  actions_enabled     = var.oldest_config.actions_enabled
  alarm_actions       = var.alarm_actions

  metric_name = var.oldest_config.metric
  namespace   = var.oldest_config.namespace
  dimensions  = { QueueName = var.queue_name }
  statistic   = var.oldest_config.statistic
  period      = var.oldest_config.period

}

##############################################
# Math Expression Alarm
##############################################
resource "aws_cloudwatch_metric_alarm" "math" {
  count = try(var.math_config.enabled, false) ? 1 : 0

  alarm_name          = var.alarm_name_math
  alarm_description   = try(var.math_config.description, "")
  comparison_operator = var.math_config.config.comparison_operator
  threshold           = var.math_config.config.threshold
  evaluation_periods  = var.math_config.config.evaluation_periods
  datapoints_to_alarm = var.math_config.config.datapoints_to_alarm
  treat_missing_data  = var.math_config.config.treat_missing_data
  actions_enabled     = var.math_config.config.actions_enabled
  alarm_actions       = var.alarm_actions

  metric_query {
    id          = "expr1"
    expression  = var.math_config.expression
    label       = var.math_config.label
    return_data = true
  }

  dynamic "metric_query" {
    for_each = var.math_config.metrics
    content {
      id          = metric_query.value.id
      label       = metric_query.value.metric
      return_data = false

      metric {
        namespace   = metric_query.value.namespace
        metric_name = metric_query.value.metric
        dimensions  = { QueueName = var.queue_name }
        stat        = metric_query.value.stat
        period      = metric_query.value.period
      }
    }
  }
}
