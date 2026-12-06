# Azure Enterprise Landing Zone (Terraform)

[![Terraform](https://img.shields.io/badge/Terraform-1.6%2B-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Microsoft_Azure-Landing_Zone-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

Modular, production-grade **Azure Landing Zone** Infrastructure-as-Code (IaC) implementing a **Hub-and-Spoke** multi-region architecture (India & USA) with **Zero Trust** security, **Azure Policy** governance, and **Trunk-Based** environment promotion (`dev`, `uat`, `prod`).

## Architecture Overview

<div align="center">
  <img src="assets/landing-zone-mindmap.png" alt="Azure Landing Zone Hierarchy, IAM, Governance & Core Pillars" width="100%" />
</div>

<br/>

<div align="center">
  <img src="assets/multi-region-architecture.jpg" alt="Multi-Region Azure Landing Zone Architecture (India & USA)" width="100%" />
</div>

<br/>

```mermaid
flowchart TB
    Users["Users"] --> FD["Azure Front Door"]
    Admin["Administrator"] --> Bastion["Azure Bastion"]

    subgraph Governance["Governance & Security"]
        Policy["Azure Policy (Built-in & Custom)"]
        IAM["Entra ID / RBAC / PIM / MFA"]
        KV["Azure Key Vault"]
    end

    subgraph India["Region: India (Hub & Spoke)"]
        AGW_IN["App Gateway + WAF + Firewall"]
        VPN_IN["VPN Gateway (S2S / ExpressRoute)"]
        FE_IN["Frontend Subnet (NSG + VMs)"]
        ILB_IN["Internal Load Balancer"]
        BE_IN["Backend Subnet (NSG + VMs)"]
        DB_IN["Database Subnet (NSG + DB VM)"]
        SA_IN["Storage Account"]
    end

    subgraph USA["Region: USA (Hub & Spoke)"]
        AGW_US["App Gateway + WAF + Firewall"]
        FE_US["Frontend Subnet (NSG + VMs)"]
        ILB_US["Internal Load Balancer"]
        BE_US["Backend Subnet (NSG + VMs)"]
        DB_US["Database Subnet (NSG + DB VM)"]
    end

    FD --> AGW_IN
    FD --> AGW_US
    AGW_IN --> FE_IN --> ILB_IN --> BE_IN --> DB_IN
    AGW_US --> FE_US --> ILB_US --> BE_US --> DB_US
    Bastion --> FE_IN
    Bastion --> BE_IN
```

## Repository Structure

```text
azure-landing-zone-terraform/
├── modules/
│   ├── azurerm_resource_group/
│   ├── azurerm_virtual_network/
│   ├── azurerm_subnet/
│   └── azurerm_virtual_machine/
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── provider.tf
│   │   ├── variables.tf
│   │   └── terraform.tfvars.example
│   ├── uat/
│   │   ├── main.tf
│   │   ├── provider.tf
│   │   ├── variables.tf
│   │   └── terraform.tfvars.example
│   └── prod/
│       ├── main.tf
│       ├── provider.tf
│       ├── variables.tf
│       └── terraform.tfvars.example
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```bash
# 1. Navigate to target environment
cd environments/dev

# 2. Copy example variables and customize
cp terraform.tfvars.example terraform.tfvars

# 3. Initialize, validate, and plan
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -out=tfplan
```

> **Security Note:** Never commit `.tfstate`, `.terraform/`, or real `.tfvars` files. Remote state is managed via Azure Storage Account backend with locking enabled.

