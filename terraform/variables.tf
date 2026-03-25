variable "aws_region" {
  description = "AWS region for deployment."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name prefix."
  type        = string
  default     = "aws-3tier-demo"
}

variable "vpc_cidr" {
  description = "VPC CIDR block."
  type        = string
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs (2 entries)."
  type        = list(string)
}

variable "private_app_subnet_cidrs" {
  description = "Private app subnet CIDRs (2 entries)."
  type        = list(string)
}

variable "private_db_subnet_cidrs" {
  description = "Private DB subnet CIDRs (2 entries)."
  type        = list(string)
}

variable "instance_type" {
  description = "EC2 instance type for app tier."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Existing EC2 key pair name."
  type        = string
}

variable "desired_capacity" {
  description = "ASG desired instances."
  type        = number
  default     = 2
}

variable "min_size" {
  description = "ASG minimum instances."
  type        = number
  default     = 2
}

variable "max_size" {
  description = "ASG maximum instances."
  type        = number
  default     = 4
}

variable "db_name" {
  description = "RDS database name."
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "RDS master username."
  type        = string
}

variable "db_password" {
  description = "RDS master password."
  type        = string
  sensitive   = true
}

variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}
