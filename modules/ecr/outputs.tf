output "repository_url" {
  description = "Repository URL used for Docker image pushes and pulls."
  value       = aws_ecr_repository.this.repository_url
}

output "repository_arn" {
  value = aws_ecr_repository.this.arn
}
