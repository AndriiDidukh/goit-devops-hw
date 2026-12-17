output "terraform_state_bucket_url" {
  description = "S3 URL of the bucket used for Terraform state."
  value       = module.s3_backend.bucket_url
}

output "terraform_lock_table_name" {
  description = "DynamoDB table used for Terraform state locking."
  value       = module.s3_backend.dynamodb_table_name
}

output "vpc_id" {
  description = "ID of the created VPC."
  value       = module.vpc.vpc_id
}

output "ecr_repository_url" {
  description = "URL of the ECR repository."
  value       = module.ecr.repository_url
}
