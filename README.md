# AWS Advanced Networking Infrastructure with Terraform

## Overview

This project showcases a **production-grade AWS networking architecture** built entirely with Terraform. It demonstrates how to design and deploy a **hub-and-spoke VPC topology** connected through a **Transit Gateway (TGW)**, secured with **AWS WAF and CloudFront**, and serving traffic via an **Application Load Balancer (ALB)**.  

The solution follows real-world enterprise design patterns to highlight scalable, secure, and highly available networking practices used in production environments.

---

## Architecture Diagram

![Architecture Diagram](./Architecture_Diagram.png)

---

## High-Level Architecture

### Core Components

- **Hub VPC**  
  Acts as the central networking hub and routing layer for all spoke VPCs. Connected to the Transit Gateway for scalable VPC-to-VPC communication.

- **Spoke VPCs**  
  - **Spoke 1 (App VPC):** Hosts the Application Load Balancer and application workloads.
  - **Spoke 2 (Database VPC):** Isolated network segment for backend and database resources.

- **Transit Gateway (TGW)**  
  Provides scalable, centralized connectivity between VPCs while simplifying routing and network management.

- **Application Load Balancer (ALB)**  
  Distributes incoming application traffic across EC2 instances or container services. Configured with both HTTP to HTTPS redirection and TLS termination.

- **AWS CloudFront**  
  A global content delivery network (CDN) used as the first entry point for traffic. Provides caching, performance acceleration, and DDoS protection.

- **AWS WAF**  
  Layer 7 firewall protection against common web attacks such as SQL injection, cross-site scripting (XSS), and bot traffic. Integrated directly with CloudFront.

---

## Repository Structure

aws-advanced-networking-infra/
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── terraform.tfvars
├── Architecture_Diagram.png
├── modules/
│ ├── vpc/
│ ├── tgw/
│ ├── alb/
│ ├── waf/
│ └── cloudfront/
└── README.md


---

## Terraform Modules Overview

| Module       | Purpose                                                       |
|--------------|---------------------------------------------------------------|
| `vpc/`       | Provisions Hub and Spoke VPCs, subnets, route tables, and IGWs. |
| `tgw/`       | Creates a Transit Gateway and attaches each VPC.              |
| `alb/`       | Deploys an Application Load Balancer with security groups and listeners. |
| `waf/`       | Configures AWS WAFv2 Web ACL for CloudFront or ALB.           |
| `cloudfront/`| Provisions CloudFront distribution and integrates with WAF.  |

---

## Deployment Instructions

### Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) v1.5+
- AWS CLI configured with proper credentials
- IAM user or role with permissions for:
  - VPC, Transit Gateway
  - EC2, ALB
  - CloudFront, WAF

---

### Steps to Deploy

```bash
# Clone the repository
git clone https://github.com/MoiseGermain/aws-advanced-networking-infra.git
cd aws-advanced-networking-infra

# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Review the plan
terraform plan

# Deploy infrastructure
terraform apply -auto-approve

## Key Design Features

Hub-and-Spoke Topology: Centralized networking model that simplifies routing and scales across multiple VPCs.

Transit Gateway: Eliminates complex peering meshes and enables scalable inter-VPC communication.

Global Edge Security: Combines CloudFront CDN with AWS WAF to secure and accelerate traffic globally.

Infrastructure as Code: Fully automated deployment using reusable Terraform modules.

TLS and Security Best Practices: HTTPS enforced at the ALB layer with TLS 1.2+ policies and WAF rules.

Real-World Use Cases

Multi-VPC application deployments with centralized networking

SaaS architectures with isolated tenant environments

Hybrid cloud designs connecting on-premises networks via TGW

High-availability web applications requiring global edge distribution

Skills Demonstrated

Infrastructure as Code (IaC): Terraform modules designed for reusability and scalability

Cloud Networking: Implementation of hub-and-spoke architecture with Transit Gateway

Load Balancing and Security: Configured ALB, CloudFront, and WAF to secure and scale workloads

Automation and Best Practices: State management, modular design, and variable-driven deployments

Learning Outcomes

How to design and implement multi-VPC networking using Transit Gateway

Best practices for subnet design, routing, and internet access

How to front web applications with CloudFront and WAF for global security

How to structure Terraform projects with modules for production readiness

License

This project is licensed under the MIT License
.
