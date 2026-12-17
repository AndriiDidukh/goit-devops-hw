variable "ecr_name" {
  type        = string
  description = "Name of the ECR repository."
}

variable "scan_on_push" {
  type        = bool
  description = "Whether to scan images when they are pushed."
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to the ECR repository."
  default     = { ManagedBy = "Terraform" }
}
