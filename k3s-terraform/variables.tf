variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}

variable "public_subnet_count" {
  type        = number
  description = "Number of public subnets (1-3)"
  default     = 2
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH."
  type        = string
  default     = "0.0.0.0/0"
}


variable "ssh_key_name" {
  description = "Existing EC2 key pair name for SSH."
  type        = string
  default     = "WEB_APP"
}



variable "server_instance_type" {
  type        = string
  description = "EC2 type for k3s server"
  default     = "t3.small"
}

variable "agent_instance_type" {
  type        = string
  description = "EC2 type for k3s agents"
  default     = "t3.small"
}

variable "agent_count" {
  type        = number
  description = "Number of k3s agent nodes"
  default     = 2
}