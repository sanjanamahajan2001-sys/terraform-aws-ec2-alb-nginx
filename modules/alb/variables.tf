variable "vpc_id" {
  description = "VPC ID for the ALB"
  type        = string
}

variable "subnet_id" {
  description = "List of public subnets for ALB"
  type        = list(string)
}

variable "public_sg_id" {
  description = "Security Group ID for ALB"
  type        = string
}

variable "target_instance_id" {
  description = "EC2 instance ID to attach to ALB"
  type        = string
}

