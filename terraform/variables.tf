variable "region" {
  type        = string
  description = "AWS region to deploy resources"
  default     = "eu-west-1"
}

variable "app_name" {
  type        = string
  description = "Name of the application"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type for ECS nodes"
  default     = "t2.micro"
}

variable "desired_capacity" {
  type        = number
  description = "Desired number of ECS instances"
  default     = 1
}

variable "min_size" {
  type        = number
  description = "Minimum size of AutoScaling group"
  default     = 1
}

variable "max_size" {
  type        = number
  description = "Maximum size of AutoScaling group"
  default     = 2
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block of the VPC"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "List of CIDRs for public subnets"
}

variable "admin_cidr" {
  type        = string
  description = "Your public IP for SSH/administration access"
}

variable "app_image_tag" {
  type        = string
  description = "Docker image tag for the web app"
}

variable "tags" {
  type        = map(string)
  description = "Additional tags for AWS resources"
  default     = {}
}

variable "key_name" {
  type        = string
  description = "Optional EC2 Key Pair name for SSH access"
  default     = ""
}
