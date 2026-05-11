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

## Folder Structure

```text
terraform-azure-iac-project/
|
|-- main.tf
|-- variables.tf
|-- outputs.tf
|-- provider.tf
|-- terraform.tfvars
|-- README.md
|-- .gitignore
|
|-- modules/
|   |-- network/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   `-- outputs.tf
|   |
|   |-- compute/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   `-- outputs.tf
|   |
|   `-- storage/
|       |-- main.tf
|       |-- variables.tf
|       `-- outputs.tf
|
`-- screenshots/
    `-- placeholder.txt
```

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

## Screenshots

Add screenshots in the `screenshots/` folder after deployment.

Recommended screenshots:

- Terraform apply success output
- Azure Resource Group overview
- Virtual Network and subnets
- Linux VM overview
- Storage Account overview
- NSG inbound security rules

## Concepts Learned

### Infrastructure as Code

This project uses Terraform files to define Azure infrastructure in code. Instead of manually creating resources in the Azure Portal, the infrastructure can be created, updated, and destroyed using commands.

### Terraform Modules

The project separates resources into modules:

- `network` module for VNet, subnets, NSG, and rules
- `compute` module for public IP, NIC, and Linux VM
- `storage` module for Azure Storage Account

This makes the code easier to read, reuse, and maintain.

### Azure Networking

The project creates a Virtual Network with separate subnets for web, application, and data tiers. This is a common cloud networking pattern used in real projects.

### Virtual Machines

The project provisions an Ubuntu Linux VM with SSH-based authentication. This is safer than hardcoding passwords.

### NSG Rules

The Network Security Group controls inbound traffic. This project allows:

- SSH on port 22
- HTTP on port 80

For better security, the SSH source IP can be restricted to your own public IP instead of `0.0.0.0/0`.

### Resource Provisioning

Terraform automatically provisions Azure resources in the correct order based on dependencies between resources and modules.

## Cost Considerations

This project uses learning-friendly resources:

- `Standard_D2s_v3` Linux VM in West US
- Standard locally redundant storage
- Standard public IP
- Basic networking resources

Azure costs vary by region and subscription. `Standard_D2s_v3` is larger than the smallest burstable VM sizes, so do not leave it running longer than needed. The VM and public IP may create charges while running. To avoid unnecessary cost, run:

```bash
terraform destroy
```

after testing the project.

## Future Improvements

- Add a simple Nginx installation script using cloud-init
- Restrict SSH access to your personal IP address
- Add a private app VM in the application subnet
- Add Azure Bastion for more secure VM access
- Add remote Terraform state using Azure Storage
- Add GitHub Actions for Terraform formatting and validation

## Push This Project to GitHub

Create a new empty repository on GitHub, then run these commands from the project folder:

```bash
git init
git add .
git commit -m "Add Terraform Azure IaC project"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/terraform-azure-iac-project.git
git push -u origin main
```

Before pushing, confirm these files are not included:

- `.terraform/`
- `terraform.tfstate`
- SSH private keys
- Any secret values

## Resume-Ready Project Description

Built an automated Azure infrastructure provisioning project using Terraform modules and Azure CLI authentication. The project creates a multi-tier network architecture with web, application, and data subnets, provisions an Ubuntu Linux virtual machine with SSH access, configures NSG rules for SSH and HTTP, and deploys an Azure Storage Account with consistent tagging and reusable variables.

## Important Notes

- Do not commit Terraform state files to GitHub.
- Do not commit SSH private keys.
- Review the Azure Portal after deployment to understand each created resource.
- Always destroy test resources when you are done to avoid unexpected billing.
