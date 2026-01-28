resource "aws_cloudwatch_metric_alarm" "sqs_math" {
  count = var.queue_config.math.enabled ? 1 : 0

  alarm_name          = "${var.queue_config.alarm_prefix}-piling-up"
  alarm_description   = var.queue_config.math.description
  comparison_operator = var.queue_config.math.config.comparison_operator
  threshold           = var.queue_config.math.config.threshold
  evaluation_periods  = var.queue_config.math.config.evaluation_periods
  datapoints_to_alarm = var.queue_config.math.config.datapoints_to_alarm
  treat_missing_data  = var.queue_config.math.config.treat_missing_data
  actions_enabled     = var.queue_config.math.config.actions_enabled
  alarm_actions       = var.alarm_actions

  metric_query {
    id          = "expr1"
    expression  = var.queue_config.math.expression
    label       = var.queue_config.math.label
    return_data = true
  }

  dynamic "metric_query" {
    for_each = var.queue_config.math.metrics
    content {
      id          = metric_query.value.id
      label       = metric_query.value.metric
      return_data = false

      metric {
        namespace   = metric_query.value.namespace
        metric_name = metric_query.value.metric
        dimensions  = { QueueName = var.queue_config.queue_name }
        stat        = metric_query.value.stat
        period      = metric_query.value.period
      }
    }
  }

  tags = var.tags
}
