# Automated Multi-Tier Infrastructure Provisioning on Azure using Terraform

## Project Overview

This project provisions a beginner-friendly multi-tier Azure infrastructure using Terraform. It is designed as a realistic college fresher DevOps portfolio project that demonstrates Infrastructure as Code, modular Terraform design, Azure networking, virtual machines, storage, and basic network security.

The infrastructure is intentionally simple enough to understand, but professional enough to show on GitHub and discuss in interviews.

## Architecture Explanation

Terraform creates one Azure Resource Group and deploys the following resources inside it:

- A Virtual Network for private communication between Azure resources
- Three subnets representing a basic multi-tier layout:
  - Web subnet
  - Application subnet
  - Data subnet
- A Network Security Group attached to the web subnet
- NSG rules to allow SSH on port 22 and HTTP on port 80
- A public IP address for the Linux VM
- A network interface connected to the web subnet
- An Ubuntu Linux virtual machine using SSH authentication
- A standard locally redundant Azure Storage Account

The Linux VM is placed in the web subnet. The application and data subnets are included to show a realistic multi-tier network foundation that can be expanded later.


## Technologies Used

- Terraform
- Azure CLI authentication
- Microsoft Azure
- Azure Virtual Network
- Azure Linux Virtual Machine
- Azure Storage Account
- Azure Network Security Group

## Prerequisites

Before deploying this project, install and configure:

- Terraform
- Azure CLI
- An active Azure subscription
- SSH client
- Git

Check installations:

```bash
terraform version
az version
git --version
```

## Azure CLI Login Steps

Login to Azure:

```bash
az login
```

If you have multiple Azure subscriptions, select the correct one:

```bash
az account list --output table
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

Confirm the active subscription:

```bash
az account show --output table
```

## SSH Key Setup

This project uses SSH authentication for the Linux VM. Password login is disabled.

Generate an SSH key:

```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/azure_iac_key
```

On Windows PowerShell, you can run:

```powershell
ssh-keygen -t rsa -b 4096 -f "$env:USERPROFILE\.ssh\azure_iac_key"
```

This creates:

- Private key: `~/.ssh/azure_iac_key`
- Public key: `~/.ssh/azure_iac_key.pub`

Never commit the private key to GitHub.

## Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Check the execution plan:

```bash
terraform plan
```

Create the Azure resources:

```bash
terraform apply
```

Destroy the Azure resources when finished:

```bash
terraform destroy
```

## Deployment Steps

1. Clone or open this project folder.
2. Login to Azure using `az login`.
3. Generate the SSH key if it does not already exist.
4. Review values in `terraform.tfvars`.
5. Run `terraform init`.
6. Run `terraform plan`.
7. Run `terraform apply`.
8. After deployment, copy the VM public IP from Terraform output.
9. Connect to the VM using SSH:

```bash
ssh -i ~/.ssh/azure_iac_key azureuser@<VM_PUBLIC_IP>
```

## Outputs

After a successful deployment, Terraform displays:

- Resource group name
- VM public IP address
- Storage account name
- Virtual network name
- Subnet names

