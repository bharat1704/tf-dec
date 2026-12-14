output "alerts_topic_arn" {
  description = "ARN of the SNS topic receiving CloudWatch alarm alerts."
  value       = aws_sns_topic.alerts.arn
}

output "dashboard_name" {
  description = "Name of the CloudWatch platform dashboard."
  value       = aws_cloudwatch_dashboard.platform.dashboard_name
}
