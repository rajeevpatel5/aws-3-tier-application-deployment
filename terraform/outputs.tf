output "vpc_id" {
  description = "VPC ID."
  value       = aws_vpc.main.id
}

output "alb_dns_name" {
  description = "ALB DNS name."
  value       = aws_lb.app_alb.dns_name
}

output "rds_endpoint" {
  description = "RDS endpoint."
  value       = aws_db_instance.mysql.address
}

output "s3_bucket_name" {
  description = "S3 bucket name for assets."
  value       = aws_s3_bucket.assets.id
}
