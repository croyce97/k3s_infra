# **Terraform AWS Infrastructure for K3s Cluster Setup**

This repository contains Terraform code to **create the necessary AWS infrastructure** (VPC, subnets, security groups, and EC2 instances,…) **before deploying a lightweight Kubernetes (K3s) cluster using Ansible**.

## **Prerequisites**

Before running this Terraform project, make sure:

- You have an **AWS account** with sufficient permissions (IAM role or access keys).
- Your AWS authentication is configured locally via one of the following:
    - aws configure (Access key + Secret key)
    - or environment variables (AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY)
    - or an AWS SSO/IAM Identity Center profile.

## **Repository Overview**

This repo includes Terraform files to:

- Create a **VPC** and multiple public subnets
- Create an **Internet Gateway** and **route table**
- Define a **Security Group** (SSH + K3s port 6443)
- Launch **EC2 instances** (Ubuntu 22.04)
- Output instance IDs and IPs for use in Ansible inventory

## **Configuration**

Edit tags in `main.tf`, variables in `variables.tf`or create a `terraform.tfvars` file to match your environment:

```yaml
aws_region       = "us-east-1"
ssh_key_name     = "YOUR_KEY_PAIR" #existing key pair on AWS
allowed_ssh_cidr = "YOUR.PUBLIC.IP/32"
instance_type    = "t3.small"
instance_count   = 2
```

## **How to Use**

```yaml
# 1. Initialize Terraform
terraform init

# 2. Validate configuration
terraform validate

# 3. Preview the plan
terraform plan -out plan.tfplan

# 4. Apply changes (create infrastructure)
terraform apply plan.tfplan

# 5. View outputs (instance IDs, IPs)
terraform output

# 6. Use the IPs in Outputs in Ansible inventory to deploy K3s

#7. Destroy the environment when you do not need:
terraform destroy
```

## **Notes**

- Ensure AWS credentials and roles are configured **before running Terraform**.
- Adjust variables as needed to fit your project.
- The generated resources are intended as the **base infrastructure** for deploying a **K3s cluster via Ansible**.