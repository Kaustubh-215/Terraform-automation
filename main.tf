#### SQS Alarms ####

module "sqs_alarms" {
  for_each         = var.sqs_queues
  source           = "./Modules/SQS_Alarms"
  queue_config     = each.value
  environment_name = var.environment_name
  alarm_actions    = var.sqs_alarm_actions
  tags             = var.tags
}









