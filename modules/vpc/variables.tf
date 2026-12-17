variable "vpc_cidr_block" {
  type        = string
  description = "CIDR block assigned to the VPC."
}

variable "public_subnets" {
  type        = list(string)
  description = "CIDR blocks for public subnets."

  validation {
    condition     = length(var.public_subnets) == 3
    error_message = "Exactly three public subnet CIDR blocks are required."
  }
}

variable "private_subnets" {
  type        = list(string)
  description = "CIDR blocks for private subnets."

  validation {
    condition     = length(var.private_subnets) == 3
    error_message = "Exactly three private subnet CIDR blocks are required."
  }
}

variable "availability_zones" {
  type        = list(string)
  description = "Availability zones for the subnets."

  validation {
    condition     = length(var.availability_zones) == 3
    error_message = "Exactly three availability zones are required."
  }
}

variable "vpc_name" {
  type        = string
  description = "Name tag prefix for VPC resources."
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to VPC resources."
  default     = { ManagedBy = "Terraform" }
}
