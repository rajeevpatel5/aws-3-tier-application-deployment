# AWS 3-Tier Application Deployment

Production-style AWS infrastructure project that deploys a 3-tier web application using:

- **Web/App tier**: EC2 + Auto Scaling Group behind an Application Load Balancer
- **Data tier**: Amazon RDS MySQL in private subnets
- **Storage tier**: Amazon S3 for static assets and artifacts
- **Networking/Security**: Custom VPC, public/private subnets, route tables, NAT Gateway, and IAM roles

This repository is designed to showcase practical cloud engineering skills for job applications.

## Architecture Overview

- Custom VPC across 2 AZs
- Public subnets:
  - ALB
  - NAT Gateway
- Private app subnets:
  - EC2 instances (Auto Scaling)
- Private DB subnets:
  - RDS MySQL Multi-AZ capable subnet group
- ALB routes HTTP traffic to EC2 target group
- EC2 instances use IAM role for secure S3 access (no hardcoded keys)

## Tech Stack

- **AWS Services**: VPC, EC2, ALB, Auto Scaling, RDS (MySQL), S3, IAM, CloudWatch (optional extension)
- **IaC**: Terraform
- **OS/App Bootstrap**: User data script (Amazon Linux 2023 + Nginx)

## Repository Structure

```text
.
├── README.md
├── .gitignore
├── architecture
│   └── diagram.md
├── scripts
│   └── user-data.sh
└── terraform
    ├── main.tf
    ├── outputs.tf
    ├── provider.tf
    ├── variables.tf
    └── terraform.tfvars.example
```

## Prerequisites

- AWS account
- Terraform >= 1.6
- AWS CLI configured (`aws configure`)
- Existing EC2 key pair in your selected region

## Quick Start

1. Clone repo and move into project:
   - `git clone <your-repo-url>`
   - `cd AWS_3_Tier_Application_Deployment/terraform`
2. Copy variables example:
   - `cp terraform.tfvars.example terraform.tfvars`
3. Edit `terraform.tfvars` with your values:
   - CIDR ranges
   - DB credentials
   - Key pair name
4. Deploy:
   - `terraform init`
   - `terraform plan`
   - `terraform apply`
5. Access app using ALB DNS output:
   - `terraform output alb_dns_name`

## Security Notes

- RDS is placed in private subnets.
- EC2 has no direct public IP in this architecture.
- IAM role is used for EC2-to-S3 access.
- Restrict SSH ingress to your own IP before production use.
- For production, use HTTPS with ACM + ALB listener on 443.

## Validation Checklist

- ALB DNS returns app response
- Auto Scaling replaces unhealthy instances automatically
- EC2 can retrieve static content/artifacts from S3
- App instances can connect to RDS endpoint
- No plaintext cloud credentials in code

## Cost Considerations

This architecture provisions billable resources (NAT Gateway, ALB, EC2, RDS, etc.). Destroy resources after testing:

- `terraform destroy`

## Resume-Ready Highlights

- Designed and deployed a highly available 3-tier AWS architecture with Terraform.
- Implemented secure VPC design using public/private subnet segmentation and NAT routing.
- Configured ALB + Auto Scaling for scalability and fault tolerance.
- Integrated EC2 app tier with RDS MySQL and S3 using IAM roles and least-privilege access.

## Future Improvements

- Add HTTPS (ACM + Route53)
- Use Secrets Manager for DB credentials
- Add CI/CD pipeline (GitHub Actions + Terraform checks)
- Add monitoring/alerts with CloudWatch dashboards and alarms
