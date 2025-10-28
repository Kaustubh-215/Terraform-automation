resource "aws_cloudwatch_composite_alarm" "sqs_composite_alarm" {
  count = var.create_composite_alarm ? 1 : 0

  alarm_name                = var.composite_alarm_name
  alarm_description         = var.composite_alarm_description
  alarm_rule                = var.composite_alarm_rule
  alarm_actions             = var.alarm_actions
  actions_enabled           = var.composite_alarm_actions_enabled
}
