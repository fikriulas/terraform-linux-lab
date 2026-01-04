# Agents

This document provides information about the AI agents and tools used in this project.

## Project Context

This is a Terraform project for managing Linux virtual machines on VMware vSphere using Infrastructure as Code (IaC) and GitOps practices with GitHub Actions.

## Technology Stack

- **Terraform**: Infrastructure as Code tool for managing VMware vSphere resources
- **GitHub Actions**: CI/CD automation platform
- **VMware vSphere**: Virtualization platform (ESXi + vCenter)
- **Self-Hosted Runner**: GitHub Actions runner deployed on a local server for vCenter access

## Key Components

### Terraform Resources
- **vsphere_virtual_machine**: Creates and manages Linux VMs
- **vsphere_datacenter**: References vCenter datacenter
- **vsphere_compute_cluster**: References vCenter cluster
- **vsphere_host**: References ESXi host
- **vsphere_network**: References network configuration
- **vsphere_datastore**: References storage datastore
- **vsphere_virtual_machine** (data source): References VM template

### GitHub Actions Workflows
- **ci.yml**: Runs terraform plan on every push/PR
- **apply.yml**: Manually triggers terraform apply to create VMs
- **destroy.yml**: Manually triggers terraform destroy to remove VMs

## Workflow

1. **Development**: Terraform code is written locally
2. **Version Control**: Code is committed and pushed to GitHub
3. **CI Pipeline**: Automatically validates configuration (terraform plan)
4. **Apply**: Manual trigger to provision VMs (terraform apply)
5. **Destroy**: Manual trigger to remove VMs (terraform destroy)

## Security Practices

- All sensitive data stored in GitHub Secrets
- terraform.tfstate excluded from version control
- terraform.tfvars excluded from version control
- Backend configuration ensures consistent state management
