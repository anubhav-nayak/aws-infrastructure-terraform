variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "vpc_cidr_block" {
  type    = string
  default = "10.10.10.0/24"
}

variable "enable_dns_support" {
  type    = bool
  default = true
}

variable "enable_dns_hostnames" {
  type    = bool
  default = true
}

variable "public_lb_subnets" {
  type = map(string)

  default = {
    "us-east-1a" = "10.10.10.128/27"
    "us-east-1b" = "10.10.10.160/27"
    "us-east-1c" = "10.10.10.224/27"
  }
}

variable "private_app_subnets" {
  type = map(string)

  default = {
    "us-east-1a" = "10.10.10.64/28"
    "us-east-1b" = "10.10.10.80/28"
    "us-east-1c" = "10.10.10.96/28"
  }
}

variable "private_db_subnets" {
  type = map(string)

  default = {
    "us-east-1a" = "10.10.10.0/28"
    "us-east-1b" = "10.10.10.16/28"
    "us-east-1c" = "10.10.10.32/28"
  }
}

variable "jump_server_subnet" {
  type = map(string)

  default = {
    "cidr_block"        = "10.10.10.192/28"
    "availability_zone" = "us-east-1a"
  }
}

variable "admin_cidr" {
  description = "Public IP address allowed to access the jump server through SSH"
  type        = string
}

variable "ami_id" {
  description = "Custom Amazon Linux 2023 AMI with Docker and Nginx"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for application servers"
  type        = string
  default     = "t3.micro"
}

variable "min_size" {
  description = "Minimum number of EC2 instances in the Auto Scaling Group"
  type        = number
  default     = 1
}

variable "desired_capacity" {
  description = "Desired number of EC2 instances in the Auto Scaling Group"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of EC2 instances in the Auto Scaling Group"
  type        = number
  default     = 3
}
