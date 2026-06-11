# AWS Infrastructure Automation using Terraform

This repository contains the Terraform configuration used to automate the deployment of core infrastructure components on AWS. 

## 🚀 Resources Created
* **AWS EC2 Instance:** Ubuntu 22.04 LTS (t3.micro) inside the Free Tier.
* **AWS S3 Bucket:** Managed cloud storage for project files.
* **AWS Security Group:** Configured inbound rules for SSH (Port 22) and HTTP (Port 80) access.

## 🛠️ Architecture & Tools Used
* **Infrastructure as Code (IaC):** Terraform v1.15.6
* **Cloud Provider:** Amazon Web Services (AWS)
* **OS:** Ubuntu Linux (Target Server)

## 📸 Proof of Deployment

### 1. Terraform Apply Success
Here is the successful completion of the infrastructure creation:
![Terraform Apply](./screenshots/1-terraform-apply.png)

### 2. AWS EC2 Instance Running
Verified the virtual server on the AWS Console:
![AWS EC2](./screenshots/2-aws-ec2.png)

### 3. AWS S3 Storage Bucket Created
Verified the unique storage bucket on AWS:
![AWS S3](./screenshots/3-aws-s3.png)

## 🧹 Infrastructure Cleanup
To optimize cost and follow AWS best practices, the infrastructure was safely torn down using:
`terraform destroy`
