# =============================================================================
# outputs.tf - Exported Values for Reference / Remote State Consumption
# =============================================================================

# ─── General ─────────────────────────────────────────────────────────────────

# =============================================================================
# output.tf - Clean & Safe Version
# =============================================================================

output "aws_account_id" {
  description = "AWS account ID"
  value       = local.account_id
}

output "aws_region" {
  description = "Deployment region"
  value       = local.region
}

output "name_prefix" {
  description = "Common name prefix"
  value       = local.name_prefix
}

# ─── SNS ───────────────────────────────

output "sns_topic_arn" {
  value = aws_sns_topic.alerts.arn
}

output "sns_topic_name" {
  value = aws_sns_topic.alerts.name
}

# ─── Log Group (Application Only) ─────

output "app_log_group_name" {
  value = aws_cloudwatch_log_group.app_logs.name
}

# ─── CPU Alarm (Match With alarms.tf Name) ─────

output "cpu_alarm_name" {
  value = aws_cloudwatch_metric_alarm.cpu_alarm.alarm_name
}

output "cpu_alarm_arn" {
  value = aws_cloudwatch_metric_alarm.cpu_alarm.arn
}

# ─── Dashboard ─────────────────────────

output "dashboard_name" {
  value = aws_cloudwatch_dashboard.main.dashboard_name
}

output "dashboard_url" {
  value = "https://${local.region}.console.aws.amazon.com/cloudwatch/home?region=${local.region}#dashboards:name=${aws_cloudwatch_dashboard.main.dashboard_name}"
}

# ─── Security ──────────────────────────

output "guardduty_detector_id" {
  value = aws_guardduty_detector.main.id
}

output "cloudtrail_arn" {
  value = aws_cloudtrail.main.arn
}

output "cloudtrail_s3_bucket_name" {
  value = aws_s3_bucket.cloudtrail.id
}