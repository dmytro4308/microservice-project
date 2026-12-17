# Terraform AWS Infrastructure & EKS Deployment (Lesson 7)

AWS infrastructure built using Terraform modules (S3 backend, VPC, ECR, and EKS) with a Django application deployed via Helm.

## Project Structure

```text
.
├── main.tf                  # Module declarations
├── backend.tf               # Remote state configuration (S3 + DynamoDB)
├── outputs.tf               # Root outputs
├── README.md                # Project documentation
├── charts/
│   └── django-app/          # Helm chart (Deployment, Service, HPA, ConfigMap)
└── modules/
    ├── s3-backend/          # S3 bucket and DynamoDB table for state locking
    ├── vpc/                 # VPC, subnets, IGW, NAT Gateway, and route tables
    ├── ecr/                 # ECR repository for Docker images
    └── eks/                 # EKS cluster and managed node group

## Modules

- **`s3-backend`** — creates a versioned S3 bucket for `terraform.tfstate` and a DynamoDB table for state locking.
- **`vpc`** — deploys a VPC (`10.0.0.0/16`), 3 public and 3 private subnets, an Internet Gateway, a NAT Gateway, and route tables.
- **`ecr`** — creates a private ECR repository with image scanning on push (`scan_on_push = true`), an access policy, and outputs the repository URL.

# 1. Provision infrastructure
terraform init
terraform apply

# 2. Configure kubectl
aws eks update-kubeconfig --region us-east-2 --name lesson-7-eks

# 3. Deploy Django app via Helm
helm install django-app ./charts/django-app

# 4. Verify resources
kubectl get pods,svc,hpa,configmap

# 5. Cleanup
helm uninstall django-app
terraform destroy