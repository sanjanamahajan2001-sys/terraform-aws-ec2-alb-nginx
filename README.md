# Terraform AWS EC2 + ALB + Nginx Project

This repository contains a modular Terraform project that deploys an EC2 instance with Nginx installed and an Application Load Balancer (ALB) pointing to it. The project is designed following Terraform best practices, modularization, and proper resource dependencies.

---

## Project Overview

Goal: Deploy a sample web application on AWS using Terraform with the following requirements:

1. Create an EC2 instance.
2. Install and configure Nginx to serve a sample HTML page.
3. Create and configure an Application Load Balancer (ALB) pointing to the EC2 instance.
4. Modular Terraform code structure with proper variables, outputs, and dependencies.
5. Verify deployment by accessing the application via ALB DNS.

---

## Project Structure

terraform-aws-ec2-alb-nginx/
├── main.tf
├── terraform.tfvars
├── modules/
│   ├── vpc/
│   │   └── main.tf
│   ├── ec2/
│   │   ├── main.tf
│   │   └── user_data.sh
│   └── alb/
│       └── main.tf
└── README.md


- modules/vpc → Creates VPC, subnets, route tables, IGW, and security group.
- modules/ec2 → Launches EC2 instance and installs Nginx via user data script.
- modules/alb → Creates Application Load Balancer, Target Group, Listener, and attaches EC2 instance.

---

## Resources Created

| Resource Type          | Name / Identifier                       | Notes                                      |
|------------------------|----------------------------------------|--------------------------------------------|
| VPC                    | terraform-vpc                           | Main VPC for project                        |
| Subnet (Public A)      | terraform-public-subnet-a               | Used for ALB and EC2                        |
| Subnet (Public B)      | terraform-public-subnet-b               | Used for ALB                                |
| Internet Gateway       | terraform-igw                           | Allows Internet access                       |
| Route Table            | terraform-public-rt                     | Associated with public subnets              |
| Security Group         | terraform-public-sg                     | Allows SSH, HTTP, HTTPS, all TCP            |
| EC2 Instance           | terraform-nginx-ec2                     | t2.micro, Nginx installed via user data     |
| ALB                    | terraform-alb                           | Application Load Balancer                    |
| Target Group           | terraform-tg                            | Points to EC2 instance                       |
| ALB Listener           | terraform-alb HTTP listener             | Listens on port 80 and forwards to Target Group |
| Target Group Attachment| EC2 instance attachment to ALB          | Connects EC2 to Target Group                |

AWS Account Details

- AWS Account ID: 971422709924
- Region: ap-south-1
- ALB DNS Name: `terraform-alb-1477135651.ap-south-1.elb.amazonaws.com` 

---

## How to Use / Deploy

### Prerequisites
- AWS account with necessary permissions (EC2, ALB, VPC, IAM)
- Terraform installed (>= v1.0)
- AWS CLI configured with access key and secret
- SSH key pair for EC2 access (used in `key_name` variable)

---

### Deployment Steps
1. Clone the repository:

git clone git@github.com:sanjanamahajan2001-sys/terraform-aws-ec2-alb-nginx.git
cd terraform-aws-ec2-alb-nginx

2. Initialize Terraform:

terraform init

3. Plan the deployment:

terraform plan

4. Apply the deployment:

terraform apply

5. Once applied, check the **ALB DNS** output:

terraform output alb_dns_name

6. Open the DNS in a browser:

http://terraform-alb-1477135651.ap-south-1.elb.amazonaws.com

- You should see the sample HTML page served by Nginx.

---

### Notes

* The project is fully modular and configurable through variables.
* EC2 instance has Nginx installed via a user data script.
* ALB is configured with two public subnets to ensure high availability.
* Security group allows SSH, HTTP, and HTTPS access.
* Terraform uses proper dependencies between modules to avoid race conditions.

---


