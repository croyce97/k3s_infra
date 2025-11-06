variable "aws_region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-east-1"
}

variable "ssh_key_name" {
  description = "Existing EC2 key pair name for SSH."
  type        = string
  default     = "WEB_APP"
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH."
  type        = string
  default     = "0.0.0.0/0"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.small"
}

variable "instance_count" {
  description = "Number of EC2 instances to launch."
  type        = number
  default     = 2
}

variable "public_subnet_count" {
  description = "Number of public subnets to create."
  type        = number
  default     = 2
}