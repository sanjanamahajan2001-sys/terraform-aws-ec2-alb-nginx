variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "ap-south-1"
}
variable "project_name" {
  description = "Name prefix for all resources"
  type        = string
}

variable "key_name" {
  description = "Name of the existing EC2 key pair to use"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH into EC2"
  type        = string
  default     = "0.0.0.0/0"
}

variable "ami_id" {
  description = "AMI ID for EC2 instance"
  type        = string
}

