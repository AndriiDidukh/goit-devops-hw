# Bootstrap note: create the bucket and DynamoDB table first (see README), then
# replace the bucket placeholder below and run `terraform init -reconfigure`.
terraform {
  backend "s3" {
    bucket         = "replace-with-globally-unique-tf-state-bucket"
    key            = "lesson-5/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
