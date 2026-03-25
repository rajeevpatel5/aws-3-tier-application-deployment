# 3-Tier AWS Architecture (Text Diagram)

```text
                          Internet
                              |
                        [ Application
                         Load Balancer ]
                              |
                  ---------------------------
                  |                         |
            [EC2 App - AZ1]          [EC2 App - AZ2]
               (Private)                (Private)
                  |                         |
                  ----------- Auto Scaling Group ---------
                              |
                      [RDS MySQL Instance]
                        (Private DB Subnets)

              [S3 Bucket: static assets/artifacts]
                       ^             |
                       | IAM Role    |
                       ---------------

VPC Components:
- 2 Public Subnets (ALB + NAT Gateway)
- 2 Private App Subnets (EC2)
- 2 Private DB Subnets (RDS)
- Internet Gateway for public subnets
- NAT Gateway for outbound internet from private subnets
```

## Suggested GitHub Screenshots to Add

- VPC resource map
- EC2 Auto Scaling group instances across AZs
- ALB target group health checks (healthy)
- RDS instance configuration page
- S3 bucket objects
- Terraform apply output (sensitive values hidden)
