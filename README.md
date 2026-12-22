# Azure Infrastructure Automation with Terraform

## Overview

This project demonstrates automated provisioning of Microsoft Azure infrastructure and deployment of a Django ToDo application using Terraform.

The infrastructure follows a modular approach, separating networking, compute, and storage resources. Application installation is automated through Azure VM Custom Script Extension and managed using a systemd service.

## Technology Stack

- Microsoft Azure
- Terraform
- GitHub Actions
- Ubuntu 22.04 LTS
- Bash
- Django
- Azure Blob Storage

## Infrastructure Components

### Network Module

- Virtual Network and Subnet
- Network Security Group
- Configurable SSH access
- Standard Public IP with static allocation
- Automatically generated DNS label

### Compute Module

- Ubuntu Linux Virtual Machine
- Network Interface
- SSH key authentication
- Disabled password authentication
- Automated application deployment using VM Custom Script Extension

### Storage Module

- Azure Storage Account
- Locally redundant storage (LRS)
- Private Blob Container
- Randomized storage account naming

## Repository Structure

```text
.
├── .github/
│   └── workflows/
│       └── terraform-validate.yml
├── app/
├── modules/
│   ├── network/
│   ├── compute/
│   └── storage/
├── backend.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── install-app.sh
├── .gitignore
└── README.md
```

## CI Pipeline

GitHub Actions automatically validates the Terraform configuration through the following steps:

1. Terraform Format Check
2. Terraform Initialization without remote backend
3. Terraform Validation

The validation workflow does not provision cloud resources.

## Prerequisites

- Terraform 1.8 or higher
- Azure CLI
- Active Azure subscription
- Azure Storage Account and Blob Container for remote state
- SSH key pair

## Getting Started

### 1. Authenticate with Azure

```bash
az login
```

### 2. Configure Terraform

Create a local `terraform.tfvars` file and provide the required values:

```hcl
resource_group_name       = "rg-todoapp-demo"
ssh_source_address_prefix = "YOUR_PUBLIC_IP/32"
ssh_key_public            = "YOUR_PUBLIC_SSH_KEY"
repository_url            = "YOUR_GITHUB_REPOSITORY_URL"
```

Additional infrastructure parameters can be configured in `variables.tf` or overridden in `terraform.tfvars`.

### 3. Configure Remote State

Configure `backend.tf` with an existing Azure Storage Account and a private `tfstate` container before initializing Terraform.

### 4. Initialize Terraform

```bash
terraform init
```

### 5. Validate and Plan

```bash
terraform fmt -check -recursive
terraform validate
terraform plan
```

### 6. Deploy Infrastructure

```bash
terraform apply
```

### 7. Access the Application

After successful deployment, retrieve the application URL:

```bash
terraform output application_url
```

Open the returned URL in a web browser.

## Security Practices

- SSH key-based authentication
- Configurable SSH source CIDR
- Private Azure Blob Storage
- Terraform state excluded from version control
- Local configuration files excluded from Git

## Project Highlights

- Modular Infrastructure as Code architecture
- Three reusable Terraform modules
- Automated application installation
- Centralized remote state management
- Automated Terraform validation with GitHub Actions

## Limitations and Resource Cleanup

This project is designed for demonstration purposes.
The Django development server is not intended for
production use. Azure resources may incur costs.