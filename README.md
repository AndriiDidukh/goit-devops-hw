# Lesson 5: AWS infrastructure with Terraform

This project provisions an AWS Terraform state backend, a VPC, and an ECR repository in `us-west-2`.

## Project structure

```text
lesson-5/
├── main.tf                         # Provider and module composition
├── backend.tf                      # Remote-state backend configuration
├── outputs.tf                      # Outputs from all modules
├── modules/
│   ├── s3-backend/                  # Versioned, encrypted state bucket and lock table
│   ├── vpc/                         # VPC, six subnets, gateways and routes
│   └── ecr/                         # ECR repository and access policy
└── README.md
```

## Modules

- `s3-backend` creates a private S3 bucket with versioning and AES-256 server-side encryption, plus an on-demand DynamoDB table whose `LockID` key is used for Terraform state locking.
- `vpc` creates one VPC, three public subnets, three private subnets, an Internet Gateway, one NAT Gateway with an Elastic IP, and route tables. A single NAT Gateway is cost-efficient for a lab; production multi-AZ workloads normally use one NAT Gateway per availability zone.
- `ecr` creates an AES-256-encrypted ECR repository, enables configurable scan-on-push, and adds a repository policy granting the current AWS account access.

## Before initialization: bootstrap remote state

Terraform cannot use an S3 backend until that bucket already exists. Pick a globally unique bucket name, replace `replace-with-globally-unique-tf-state-bucket` in both `main.tf` and `backend.tf`, then bootstrap the backend resources once using local state:

```bash
terraform init -backend=false
terraform apply -target=module.s3_backend
terraform init -reconfigure
```

After bootstrap, use the normal workflow:

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

Configure AWS credentials (for example with `aws configure`) before running Terraform. Do not run `destroy` if the remote state bucket must be retained.
