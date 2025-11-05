variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "public_sg_id" {
  description = "Security group ID"
  type        = string
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

