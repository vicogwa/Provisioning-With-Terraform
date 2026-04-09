README.md
# Terraform AWS Full Deployment (Week 7 Project)

## 📌 Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform to provision a complete AWS environment. The deployment includes a Virtual Private Cloud (VPC), public subnet, internet gateway, route table, security group, and an EC2 instance configured for SSH access.

The infrastructure is fully automated using Terraform and deployed on AWS.

---

## 🏗️ Architecture

The following components are provisioned:

- VPC (10.0.0.0/16)
- Public Subnet (10.0.1.0/24)
- Internet Gateway
- Route Table with internet access
- Security Group (SSH + HTTP access)
- EC2 Instance (Amazon Linux 2)

---

## 📂 Project Structure


week7-terraform/
└── 5-full-deployment/
├── main.tf
├── variables.tf
├── outputs.tf


---

## ⚙️ Prerequisites

- AWS Account configured
- AWS CLI installed
- Terraform installed (v1+)
- Git Bash / Terminal
- SSH key pair (`.pem` file)

---

## 🚀 Deployment Steps

### 1. Initialize Terraform

```bash
terraform init
2. Validate configuration
terraform validate
3. Preview infrastructure
terraform plan -var="my_ip=YOUR_IP/32"
4. Deploy infrastructure
terraform apply -var="my_ip=YOUR_IP/32" -auto-approve
5. Get output (Public IP)
public_ip = "18.212.56.144"
🔐 SSH Access
Fix permissions for PEM file
chmod 400 ~/3tier-key.pem
SSH into EC2 instance
ssh -i ~/3tier-key.pem ec2-user@<PUBLIC_IP>

Example:

ssh -i ~/3tier-key.pem ec2-user@18.212.56.144
🛠️ Issues Encountered & Fixes
❌ Issue 1: PEM file not found

Error:

Identity file not accessible

Fix:

Correct path used: ~/3tier-key.pem
❌ Issue 2: Permission denied (publickey)

Cause:

Wrong key pair used OR missing key_name in Terraform

Fix:

Add to EC2 resource:

key_name = "3tier-key"

Then re-run:

terraform apply
❌ Issue 3: SSH connection failed

Cause:

Security group misconfiguration or wrong IP

Fix:

Ensure inbound rule:

Port: 22
Source: YOUR_IP/32
☁️ Final Working Result

After fixes:

EC2 instance successfully created
Public IP assigned
SSH connection established
Linux server accessible via terminal
🔄 Terraform Commands Summary
terraform init
terraform validate
terraform plan -var="my_ip=YOUR_IP/32"
terraform apply -var="my_ip=YOUR_IP/32"
terraform destroy