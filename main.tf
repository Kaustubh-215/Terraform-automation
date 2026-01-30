#### RDS Alarms ####

module "rds_alarms" {
  for_each         = var.rds_clusters
  source           = "./Modules/RDS_Alarms"
  instance_config  = each.value
  environment_name = var.environment_name
  alarm_actions    = var.rds_alarm_actions
  tags             = var.tags
}


#### SQS Alarms ####

module "sqs_alarms" {
  for_each         = var.sqs_queues
  source           = "./Modules/SQS_Alarms"
  queue_config     = each.value
  environment_name = var.environment_name
  alarm_actions    = var.sqs_alarm_actions
  tags             = var.tags
}



#### ASG Alarms ####

module "asg_alarms" {
  for_each         = var.asg_groups
  source           = "./Modules/ASG_Alarms"
  asg_config       = each.value
  environment_name = var.environment_name
  alarm_actions    = var.asg_alarm_actions
  tags             = var.tags
}






