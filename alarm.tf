# =============================================================================
# alarms.tf - CloudWatch Alarms with SNS Notifications
# =============================================================================

# ─── CPU Utilization Alarm ────────────────────────────────────────────────────
# Triggers when EC2 CPU goes above the threshold for N consecutive periods

resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {
  alarm_name          = "${local.name_prefix}-cpu-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80

  dimensions = {
    InstanceId = var.ec2_instance_id
  }

  alarm_actions = [aws_sns_topic.alerts.arn]

  tags = local.common_tags
}
