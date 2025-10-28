resource "aws_cloudwatch_metric_alarm" "sqs_visible" {
  count = var.type == "sqs" && var.visible_threshold != null && var.enable_sqs_visible_messages_alarm ? 1 : 0

  alarm_name          = "${var.alarm_prefix}-Queue-Visible-Messages"
  metric_name         = "ApproximateNumberOfMessagesVisible"
  namespace           = "AWS/SQS"
  statistic           = var.sqs_visible_alarm_config.statistic
  period              = var.sqs_visible_alarm_config.period
  evaluation_periods  = var.sqs_visible_alarm_config.evaluation_periods
  datapoints_to_alarm = var.sqs_visible_alarm_config.datapoints_to_alarm
  threshold           = var.visible_threshold
  comparison_operator = var.sqs_visible_comparison_operator
  treat_missing_data  = var.sqs_visible_treat_missing_data
 # alarm_actions       = var.sqs_visible_messages_alarm_actions_enabled ? var.alarm_actions : []
  alarm_actions   = var.alarm_actions
  actions_enabled = var.sqs_visible_messages_alarm_actions_enabled
  alarm_description   = var.sqs_visible_messages_alarm_description
  dimensions = {
    QueueName = var.queue_name
  }

     # unit = var.unit
   unit = startswith(var.queue_name, "hk-sqs-rate-calendar-worker") ? var.unit : null

   }

resource "aws_cloudwatch_metric_alarm" "sqs_oldest" {
  count = var.type == "sqs" && var.oldest_message_age_threshold != null && var.enable_sqs_oldest_messages_alarm ? 1 : 0

  alarm_name          = "${var.alarm_prefix}-Queue-Oldest-Message"
  metric_name         = "ApproximateAgeOfOldestMessage"
  namespace           = "AWS/SQS"
  statistic           = var.sqs_oldest_alarm_config.statistic
  period              = var.sqs_oldest_alarm_config.period
  evaluation_periods  = var.sqs_oldest_alarm_config.evaluation_periods
  datapoints_to_alarm = var.sqs_oldest_alarm_config.datapoints_to_alarm
  threshold           = var.oldest_message_age_threshold
  comparison_operator = var.sqs_oldest_message_comparison_operator
  treat_missing_data  = var.sqs_oldest_treat_missing_data
 # alarm_actions       = var.sqs_oldest_messages_alarm_actions_enabled ? var.alarm_actions : []
  alarm_actions   = var.alarm_actions
  actions_enabled = var.sqs_oldest_messages_alarm_actions_enabled 
  alarm_description   = var.sqs_oldest_messages_alarm_description
  dimensions = {
    QueueName = var.queue_name
  }
  
     # unit = var.unit
  unit = startswith(var.queue_name, "hk-sqs-rate-calendar-worker") ? var.unit : null

   }

resource "aws_cloudwatch_metric_alarm" "sqs_deleted" {
  count = var.type == "sqs" && var.deleted_messages_threshold != null && var.enable_sqs_deleted_messages_alarm ? 1 : 0

  alarm_name          = "${var.alarm_prefix}-Queue-00-Deletion-Rate"
  metric_name         = "NumberOfMessagesDeleted"
  namespace           = "AWS/SQS"
  statistic           = var.sqs_deleted_messages_alarm_config.statistic
  period              = var.sqs_deleted_messages_alarm_config.period
  evaluation_periods  = var.sqs_deleted_messages_alarm_config.evaluation_periods
  datapoints_to_alarm = var.sqs_deleted_messages_alarm_config.datapoints_to_alarm
  threshold           = var.deleted_messages_threshold
  comparison_operator = var.sqs_deleted_comparison_operator
  treat_missing_data  = var.sqs_deleted_treat_missing_data
 # alarm_actions       = var.sqs_deleted_messages_alarm_actions_enabled ? var.alarm_actions : []
  alarm_actions   = var.alarm_actions
  actions_enabled = var.sqs_deleted_messages_alarm_actions_enabled
  alarm_description   = var.sqs_deleted_messages_alarm_description
  dimensions = {
    QueueName = var.queue_name
  }

     # unit = var.unit
   unit = startswith(var.queue_name, "hk-sqs-rate-calendar-worker") ? var.unit : null
 
  } 
