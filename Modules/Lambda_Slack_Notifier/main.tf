resource "aws_lambda_permission" "allow_sns" {
  statement_id  = "AllowExecutionFromSNS"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_function_name
  principal     = "sns.amazonaws.com"
  source_arn    = var.sns_topic_arn
}

resource "aws_sns_topic_subscription" "slack_lambda" {
  topic_arn = var.sns_topic_arn
  protocol  = "lambda"
  endpoint  = var.lambda_function_arn
}
