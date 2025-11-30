resource "aws_cloudwatch_composite_alarm" "this" {
  count             = var.enabled ? 1 : 0
  alarm_name        = var.composite_alarm_name
  alarm_description = var.composite_alarm_description
  actions_enabled   = var.composite_alarm_actions_enabled
  alarm_actions     = var.alarm_actions
  alarm_rule        = trimspace(var.composite_alarm_rule)
}
