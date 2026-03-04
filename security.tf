########################################
# S3 Bucket for CloudTrail Logs
########################################

resource "aws_s3_bucket" "cloudtrail" {
  bucket = "pooja-cloudtrail-logs-123456"

  tags = {
    Name        = "cloudtrail-logs"
    Environment = "prod"
  }
}

########################################
# S3 Bucket Policy for CloudTrail
########################################

resource "aws_s3_bucket_policy" "cloudtrail_policy" {
  bucket = aws_s3_bucket.cloudtrail.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AWSCloudTrailAclCheck"
        Effect = "Allow"
        Principal = {
          Service = "cloudtrail.amazonaws.com"
        }
        Action   = "s3:GetBucketAcl"
        Resource = aws_s3_bucket.cloudtrail.arn
      },
      {
        Sid    = "AWSCloudTrailWrite"
        Effect = "Allow"
        Principal = {
          Service = "cloudtrail.amazonaws.com"
        }
        Action   = "s3:PutObject"
        Resource = "${aws_s3_bucket.cloudtrail.arn}/*"
        Condition = {
          StringEquals = {
            "s3:x-amz-acl" = "bucket-owner-full-control"
          }
        }
      }
    ]
  })
}

########################################
# CloudTrail
########################################

resource "aws_cloudtrail" "main" {
  name                          = "aws-monitoring-prod-trail"
  s3_bucket_name                = aws_s3_bucket.cloudtrail.id
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_logging                = true

  depends_on = [
    aws_s3_bucket_policy.cloudtrail_policy
  ]
}

########################################
# GuardDuty
########################################

resource "aws_guardduty_detector" "main" {
  enable = true
}