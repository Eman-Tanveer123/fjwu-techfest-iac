variable "aws_region" {
  description = "AWS region for Tech Fest infrastructure"
  type        = string
  default     = "ap-south-1"

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-[0-9]$", var.aws_region))
    error_message = "aws_region must be a valid AWS region identifier such as ap-south-1."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "instance_type" {
  description = "Free-tier EC2 instance type"
  type        = string
  default     = "t3.micro"

  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.instance_type)
    error_message = "instance_type must be a free-tier eligible size (t2.micro or t3.micro)."
  }
}

variable "instance_count" {
  description = "Number of Ubuntu EC2 web servers"
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count >= 2 && var.instance_count <= 4
    error_message = "instance_count must be at least 2 for load balancing."
  }
}

variable "my_ip_cidr" {
  description = "Your public IPv4 address in CIDR format (e.g., 111.68.96.22/32)"
  type        = string

  validation {
    condition     = can(cidrhost(var.my_ip_cidr, 0))
    error_message = "my_ip_cidr must be a valid CIDR block."
  }
}

variable "key_name" {
  description = "Name of an existing AWS EC2 Key Pair for SSH access"
  type        = string
}
