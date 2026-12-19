# AWS Infrastructure Automation Using Terraform & GitHub Actions

## Project Overview

This project automates AWS infrastructure provisioning using Terraform and GitHub Actions.

The infrastructure follows a modular Terraform structure. GitHub Actions automates Terraform validation, planning, and deployment.

## Project Objectives

- Automate AWS infrastructure provisioning.
- Implement reusable Terraform modules.
- Configure remote state storage using Amazon S3.
- Automate infrastructure deployment using GitHub Actions.
- Deploy a sample web application on EC2 using Nginx.

## AWS Resources

- VPC
- Two Public Subnets
- Internet Gateway
- Route Table and Associations
- Security Group
- EC2 Instance
- Elastic IP
- S3 Bucket
- IAM Role

## Terraform Modules

- Networking Module
- Compute Module

## Security

- S3 Versioning Enabled
- AES256 Server-Side Encryption
- S3 Public Access Block
- Restricted SSH Access
- IAM Role for EC2

## Application Deployment

The EC2 instance uses User Data to:

- Install Nginx
- Enable and start the Nginx service
- Deploy a sample HTML landing page

## Remote State Management

Terraform state is stored in an Amazon S3 bucket.

- Remote state storage
- State locking enabled
- Encryption enabled

## CI/CD Automation

GitHub Actions is used to automate the Terraform workflow.

 workflow:

- Checkout source code
- Terraform Format
- Terraform Init
- Terraform Validate
- Terraform Plan
- Upload Plan Artifact
- Manual Approval
- Terraform Apply
- Deployment Validation

## AWS Region

US East (N. Virginia), `us-east-1`

## Tools and Technologies

- AWS
- Terraform
- Git
- GitHub
- GitHub Actions
- Nginx