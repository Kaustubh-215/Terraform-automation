##############################################
# Apply common config to all queues in the list
##############################################
module "sqs_alarms_common" {
  for_each   = toset(var.common_sqs_queue_names)
  source     = "./modules/SQS_Alarms"
  queue_name = each.value

  alarm_name_visible = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.value, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.value, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.value, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.value, "${var.environment_name}-${var.region}-", "")
  )}-messages-visible"
  alarm_name_deleted = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.value, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.value, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.value, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.value, "${var.environment_name}-${var.region}-", "")
  )}-messages-deleted"
  alarm_name_oldest = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.value, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.value, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.value, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.value, "${var.environment_name}-${var.region}-", "")
  )}-oldest-message"
  alarm_name_math = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.value, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.value, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.value, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.value, "${var.environment_name}-${var.region}-", "")
  )}-piling-up"
  environment_name = var.environment_name
  alarm_actions    = var.sqs_alarm_actions
  tags             = var.tags

  visible_config = var.common_sqs_metric_config.visible
  deleted_config = var.common_sqs_metric_config.deleted
  oldest_config  = var.common_sqs_metric_config.oldest
  math_config    = var.common_sqs_math_config
}
##############################################
# Apply overrides for special queues
##############################################
module "sqs_alarms_special" {
  for_each   = var.sqs_queues
  source     = "./modules/SQS_Alarms"
  queue_name = each.value.queue_name


  alarm_name_visible = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.key, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.key, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.key, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.key, "${var.environment_name}-${var.region}-", "")
  )}-messages-visible"
  alarm_name_deleted = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.key, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.key, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.key, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.key, "${var.environment_name}-${var.region}-", "")
  )}-messages-deleted"
  alarm_name_oldest = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.key, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.key, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.key, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.key, "${var.environment_name}-${var.region}-", "")
  )}-oldest-message"
  alarm_name_math = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.key, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.key, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.key, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.key, "${var.environment_name}-${var.region}-", "")
  )}-piling-up"


  environment_name = var.environment_name
  alarm_actions    = var.sqs_alarm_actions
  tags             = var.tags

  visible_config = try(each.value.visible_override, { enabled = false })
  deleted_config = try(each.value.deleted_override, { enabled = false })
  oldest_config  = try(each.value.oldest_override, { enabled = false })
  math_config    = try(each.value.math_override, { enabled = false })
}



##############################################
# Apply common config to all RDS instances
##############################################
module "rds_alarms_common_writer" {
  for_each = toset(var.common_rds_cluster_names)

  source      = "./modules/RDS_Alarms"
  instance_id = "${each.value}-writer"
  #instance_id = each.key

  alarm_name_cpu = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.value, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.value, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.value, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.value, "${var.environment_name}-${var.region}-", "")
  )}-cpu-utilization"

  alarm_name_connections = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.value, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.value, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.value, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.value, "${var.environment_name}-${var.region}-", "")
  )}-db-connections"

  environment_name      = var.environment_name
  alarm_actions         = var.rds_alarm_actions
  tags                  = var.tags
  db_cluster_identifier = each.value
  #db_cluster_identifier = each.value.db_cluster_identifier
  role                  = "WRITER"
  cpu_config            = var.common_rds_metric_config.cpu_utilization
  db_connections_config = var.common_rds_metric_config.db_connections
}



module "rds_alarms_common_reader" {
  for_each = toset(var.common_rds_cluster_names)

  source      = "./modules/RDS_Alarms"
  instance_id = "${each.value}-reader"

  alarm_name_cpu = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.value, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.value, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.value, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.value, "${var.environment_name}-${var.region}-", "")
  )}-cpu-utilization"

  alarm_name_connections = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.value, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.value, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.value, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.value, "${var.environment_name}-${var.region}-", "")
  )}-db-connections"

  environment_name      = var.environment_name
  alarm_actions         = var.rds_alarm_actions
  tags                  = var.tags
  db_cluster_identifier = each.value
  role                  = "READER"
  cpu_config            = var.common_rds_metric_config.cpu_utilization
  db_connections_config = var.common_rds_metric_config.db_connections
}

##############################################
# Apply overrides for special RDS instances
##############################################
module "rds_alarms_special" {
  for_each    = var.rds_instances
  source      = "./modules/RDS_Alarms"
  instance_id = each.value.instance_id
  alarm_name_cpu = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.key, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.key, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.key, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.key, "${var.environment_name}-${var.region}-", "")
  )}-cpu-utilization"

  alarm_name_connections = "${var.environment_name}-${var.region}-${(
    startswith(replace(each.key, "${var.environment_name}-${var.region}-", ""), "hk-")
    ? substr(replace(each.key, "${var.environment_name}-${var.region}-", ""), 3, length(replace(each.key, "${var.environment_name}-${var.region}-", "")) - 3)
    : replace(each.key, "${var.environment_name}-${var.region}-", "")
  )}-db-connections"

  environment_name      = var.environment_name
  alarm_actions         = var.rds_alarm_actions
  tags                  = var.tags
  db_cluster_identifier = each.value.db_cluster_identifier
  role                  = each.value.role
  cpu_config            = try(each.value.cpu_override, { enabled = false })
  db_connections_config = try(each.value.db_connections_override, { enabled = false })
}



##############################################
# Common ASG CPU alarms
##############################################
module "asg_alarms_common_cpu" {
  for_each = toset(var.common_asg_names)
  source   = "./modules/ASG_Alarms"
  asg_name = each.value

  alarm_name_cpu = "${var.environment_name}-${var.region}-${each.value}-cpu-utilization"

  environment_name = var.environment_name
  alarm_actions    = var.asg_alarm_actions
  tags             = var.tags

  cpu_config = var.common_asg_metric_config.cpu_utilization
}

##############################################
# Common ASG More Than Desired alarms
##############################################
module "asg_alarms_common_more_than" {
  for_each = toset(var.common_asg_names)
  source   = "./modules/ASG_Alarms"
  asg_name = each.value

  alarm_name_more_than = "${var.environment_name}-${var.region}-${each.value}-more-than-desired"

  environment_name = var.environment_name
  alarm_actions    = var.asg_alarm_actions
  tags             = var.tags

  more_than_config = var.common_asg_metric_config.more_than_desired
}

##############################################
# Common ASG Less Than Desired alarms
##############################################
module "asg_alarms_common_less_than" {
  for_each = toset(var.common_asg_names)
  source   = "./modules/ASG_Alarms"
  asg_name = each.value

  alarm_name_less_than = "${var.environment_name}-${var.region}-${each.value}-less-than-desired"

  environment_name = var.environment_name
  alarm_actions    = var.asg_alarm_actions
  tags             = var.tags

  less_than_config = var.common_asg_metric_config.less_than_desired
}

##############################################
# Special ASG CPU alarms
##############################################
module "asg_alarms_special_cpu" {
  for_each = { for k, v in var.asg_instances : k => v if try(v.cpu_override.enabled, false) }
  source   = "./modules/ASG_Alarms"
  asg_name = each.value.asg_name

  alarm_name_cpu = "${each.value.alarm_prefix}-cpu-utilization"

  environment_name = var.environment_name
  alarm_actions    = var.asg_alarm_actions
  tags             = var.tags

  cpu_config = each.value.cpu_override
}

##############################################
# Special ASG More Than Desired alarms
##############################################
module "asg_alarms_special_more_than" {
  for_each = { for k, v in var.asg_instances : k => v if try(v.more_than_override.enabled, false) }
  source   = "./modules/ASG_Alarms"
  asg_name = each.value.asg_name

  alarm_name_more_than = "${each.value.alarm_prefix}-more-than-desired"

  environment_name = var.environment_name
  alarm_actions    = var.asg_alarm_actions
  tags             = var.tags

  more_than_config = each.value.more_than_override
}

##############################################
# Special ASG Less Than Desired alarms
##############################################
module "asg_alarms_special_less_than" {
  for_each = { for k, v in var.asg_instances : k => v if try(v.less_than_override.enabled, false) }
  source   = "./modules/ASG_Alarms"
  asg_name = each.value.asg_name

  alarm_name_less_than = "${each.value.alarm_prefix}-less-than-desired"

  environment_name = var.environment_name
  alarm_actions    = var.asg_alarm_actions
  tags             = var.tags

  less_than_config = each.value.less_than_override
}


##############################################
# Common TG Unhealthy Hosts alarms
##############################################
module "tg_alarms_common_unhealthy" {
  for_each = toset(var.common_tg_names)
  source   = "./modules/TG_Alarms"
  tg_name  = each.value

  alarm_name_unhealthy = "${var.environment_name}-${var.region}-${each.value}-tg-unhealthy-hosts"

  environment_name = var.environment_name
  alarm_actions    = var.tg_alarm_actions
  tags             = var.tags

  unhealthy_config = var.common_tg_metric_config.unhealthy_hosts
}

##############################################
# Common TG Response Time alarms
##############################################
module "tg_alarms_common_response_time" {
  for_each = toset(var.common_tg_names)
  source   = "./modules/TG_Alarms"
  tg_name  = each.value

  alarm_name_response_time = "${var.environment_name}-${var.region}-${each.value}-tg-response-time"

  environment_name = var.environment_name
  alarm_actions    = var.tg_alarm_actions
  tags             = var.tags

  response_time_config = var.common_tg_metric_config.response_time
}

##############################################
# Special TG Unhealthy Hosts alarms
##############################################
module "tg_alarms_special_unhealthy" {
  for_each = { for k, v in var.tg_instances : k => v if try(v.unhealthy_override.enabled, false) }
  source   = "./modules/TG_Alarms"
  tg_name  = each.value.tg_name

  alarm_name_unhealthy = "${each.value.alarm_prefix}-tg-unhealthy-hosts"

  environment_name = var.environment_name
  alarm_actions    = var.tg_alarm_actions
  tags             = var.tags

  unhealthy_config = each.value.unhealthy_override
}

##############################################
# Special TG Response Time alarms
##############################################
module "tg_alarms_special_response_time" {
  for_each = { for k, v in var.tg_instances : k => v if try(v.response_time_override.enabled, false) }
  source   = "./modules/TG_Alarms"
  tg_name  = each.value.tg_name

  alarm_name_response_time = "${each.value.alarm_prefix}-tg-response-time"

  environment_name = var.environment_name
  alarm_actions    = var.tg_alarm_actions
  tags             = var.tags

  response_time_config = each.value.response_time_override
}
