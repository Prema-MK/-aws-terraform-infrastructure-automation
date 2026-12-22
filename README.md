# AWS Infrastructure Automation Using Terraform & GitHub Actions

## Project Overview

This project automates AWS infrastructure provisioning using Terraform and GitHub Actions.

The infrastructure follows a modular Terraform structure. GitHub Actions automates Terraform formatting, validation, planning, and deployment.

The project also deploys a sample web application on an Amazon EC2 instance using Nginx.

## Project Objectives

- Automate AWS infrastructure provisioning.
- Implement reusable Terraform modules.
- Configure remote state storage using Amazon S3.
- Enable Terraform state locking.
- Automate infrastructure deployment using GitHub Actions.
- Deploy a sample web application on EC2 using Nginx.

## AWS Resources

The project provisions the following AWS resources:

- VPC
- Two Public Subnets
- Internet Gateway
- Route Table and Associations
- Security Group
- EC2 Instance
- Elastic IP
- Amazon S3 Bucket
- IAM Role
- IAM Instance Profile

## Terraform Project Structure

```text
.
├── modules/
│   ├── networking/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── .github/
│   └── workflows/
│       └── terraform.yml
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── terraform.tfvars
├── backend.tf
├── userdata.sh
├── s3.tf
├── .gitignore
└── README.md
```

## Terraform Modules

### Networking Module

Creates and manages:

- VPC
- Public Subnets
- Internet Gateway
- Route Table
- Route Table Associations
- Security Group

### Compute Module

Creates and manages:

- EC2 Instance
- IAM Role
- IAM Instance Profile
- Elastic IP
- Elastic IP Association

## Security Configuration

- S3 bucket versioning enabled.
- AES256 server-side encryption enabled.
- S3 public access blocked.
- SSH access restricted to the administrator IP.
- HTTP access enabled for the web application.
- IAM role assigned to the EC2 instance.
- GitHub Actions authenticates with AWS using OpenID Connect (OIDC).
- No hardcoded AWS access keys in Terraform configuration.

## Application Deployment

The EC2 instance uses a User Data script to:

1. Update system packages.
2. Install Nginx.
3. Enable the Nginx service.
4. Start the Nginx service.
5. Deploy a sample HTML landing page.

## Remote State Management

Terraform state is stored in an Amazon S3 bucket.

Configuration includes:

- Remote state storage.
- State locking using S3 lock files.
- Server-side encryption.
- S3 bucket versioning.

## CI/CD Automation

GitHub Actions automates the Terraform deployment workflow.

Workflow stages:

1. Checkout source code.
2. Configure Terraform.
3. Configure AWS credentials using OIDC.
4. Run Terraform Format.
5. Run Terraform Init.
6. Run Terraform Validate.
7. Generate Terraform Plan.
8. Upload the Terraform Plan artifact.
9. Wait for production environment approval.
10. Run Terraform Apply.
11. Display Terraform outputs.

The workflow runs on pushes to the `main` branch and supports manual execution.

## Deployment Details

| Component | Status |
|---|---|
| Terraform Format | Successful |
| Terraform Validate | Successful |
| Terraform Plan | Successful |
| Terraform Apply | Successful |
| AWS Infrastructure | Deployed |
| EC2 Instance | Running |
| Nginx | Running |
| Website Verification | Successful |

## Live Application

Website URL:

http://3.223.8.76

The landing page displays:

- Welcome!
- AWS Infrastructure Automation Using Terraform
- EC2 instance deployed successfully using Terraform.
- Nginx is running successfully.

## Terraform Outputs

| Output | Value |
|---|---|
| AWS Region | us-east-1 |
| EC2 Instance ID | i-05130c10534de1580 |
| Elastic IP | 3.223.8.76 |
| VPC ID | vpc-0d82aec3154d75b12 |
| Security Group ID | sg-09ed0c66a0b31f5e4 |

## AWS Region

US East (N. Virginia), `us-east-1`

## Tools and Technologies

- Amazon Web Services (AWS)
- Terraform
- Git
- GitHub
- GitHub Actions
- Amazon EC2
- Amazon S3
- AWS IAM
- Nginx

## Project Completion

The Terraform infrastructure deployment completed successfully through GitHub Actions.

The EC2 instance is running, Nginx is active, and the sample web application is accessible through its Elastic IP address.