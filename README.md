# AWS Cloudwatch Dashboard For Comprensive Monitoring Using Terraform

Production-grade Infrastructure as Code (IaC) solution to implement centralized monitoring, logging, alerting, and security automation on AWS.

- Primary Region: ap-south-1 (Mumbai)

- Billing Metrics Region: us-east-1

## Overview

This project provisions a fully automated monitoring and security architecture using Terraform.

#### Integrated AWS Services:

- Amazon CloudWatch – Metrics, Logs, Alarms, Dashboards

- Amazon Simple Notification Service – Alert Notifications

- Amazon GuardDuty – Threat Detection

- AWS CloudTrail – API Activity Logging

- AWS Config – Compliance & Resource Tracking

- Amazon S3 – Secure Log Storage

All components are deployed using Terraform following Infrastructure as Code best practices.

## High-Level Architecture
###  Monitoring & Alert Flow

#### Application Logs

→ CloudWatch Log Group

→ Metric Filter

→ Custom Metric

→ CloudWatch Alarm

→ SNS Topic

→ Email Notification

#### Security & Compliance Flow

User/API Calls

→ CloudTrail

→ Encrypted S3 Bucket

#### Infrastructure Changes

→ AWS Config

#### Threat Activity

→ GuardDuty

## Architecture Diagram

![](./Img/Architecture.png)

## Structure
      aws-monitoring/
      │
      ├── provider.tf
      ├── variables.tf
      ├── sns.tf
      ├── logs.tf
      ├── alarms.tf
      ├── dashboard.tf
      ├── security.tf
      ├── terraform.tf
      ├── outputs.tf
      ├── terraform.tfvars.example
      └── README.md

## Implementation Breakdown

### 1️⃣ Provider Configuration

- Default region → ap-south-1

- Billing metrics provider alias → us-east-1

- Terraform version constraint added

- AWS provider version pinned (~> 5.0)

### 2️⃣ SNS Alerting System

- Created SNS topic for monitoring alerts

- Enabled KMS encryption

- Configured email subscription

- Alarm actions linked to SNS topic

### SNS Dashboard
![](./Img/SNS%20Dashboard.png)

### SNS Subscription

![](./Img/SNS%20Suscription.png)

## 3️⃣ CloudWatch Log Monitoring

Log group created with 30-day retention

Metric filters configured:

- ERROR → ApplicationErrorCount

- CRITICAL → CriticalErrorCount

Custom metrics generated from logs

![](./Img/Cloudwatch%20graph.png)

## 4️⃣ CloudWatch Alarm Configuration

### Configured alarms:

- CPUUtilization > 80%

- ApplicationErrorCount > 5

- CriticalErrorCount > 0

- NetworkIn spike detection

### Alarm settings:

- Period: 300 seconds

- Evaluation periods: 2

- treat_missing_data = notBreaching

- Action → SNS

![](./Img/Alarm.png)

## 5️⃣ CloudWatch Dashboard

### Dashboard Widgets:

- EC2 CPU Graph

- Network In/Out

- Application Error Metrics

- Critical Error Metrics

- Billing Graph (us-east-1)

- Alarm Status Widget

![](./Img/cloudwatch%20log.png)

## 6️⃣ Security Services Enabled
### GuardDuty

- Detector enabled

- Malware protection for S3

- EBS scanning enabled

![](./Img/GuardDuty.png)

## S3 Bucket

![](./Img/S3bucket%20upload.png)

## CloudTrail

- Multi-region trail enabled

- Log file validation enabled

- Integrated with encrypted S3 bucket

- API activity tracking enabled

## AWS Config

- Configuration recorder enabled

- All resources recorded

- IAM global resources included

- Snapshots stored securely in S3

## 7️⃣ Secure S3 Configuration

- For CloudTrail and Config logs:

- Versioning enabled

- Server-side encryption enabled

- Public access blocked

- Lifecycle policies configured

- Security-first storage design implemented.

## Deployment Guide
### Step 1 – Clone Repository

     git clone <repo-url>
     cd aws-monitoring

### Step 2 – Configure Credentials

Using AWS Profile:

      export AWS_PROFILE=my-profile

### Step 3 – Create terraform.tfvars

    cp terraform.tfvars.example terraform.tfvars

Update:

- alert_email

- ec2_instance_id

- cloudtrail_s3_bucket_name

### Step 4 – Deploy

       terraform init
       terraform plan -out=tfplan
       terraform apply tfplan

### Step 5 – Confirm SNS Subscription

Check email inbox and confirm subscription.

Without confirmation, alerts will not be delivered.

![](./Img/sns.jpeg)

![](./Img/SNS%20Confirm.jpeg)

## Testing Procedures

Test CPU Alarm

Install stress tool:

    sudo yum install stress -y
    stress --cpu 4 --timeout 600

![](./Img/stress.png)

## Destroy Infrastructure

       terraform destroy

If S3 contains objects:

- Enable “Show versions”

- Delete all versions

- Run destroy again

## Security Controls Implemented

- S3 versioning enabled

- SSE encryption enabled

- Public access blocked

- SNS encrypted using KMS

- Multi-region CloudTrail

- Log validation enabled

- Least privilege IAM roles

- No hardcoded credentials

- Terraform state excluded via .gitignore

## Author

Pooja Jadhav

jadhavpooja87970@gmail.com

Github: https://github.com/iampooja-jadhav

Linkedin: https://www.linkedin.com/in/pooja-jadhav-69135531b/

Medium : https://medium.com/@jadhavpooja87970