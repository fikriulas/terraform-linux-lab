# Terraform Linux Lab on VMware vSphere

This project uses Terraform and GitHub Actions to provision and manage Linux virtual machines on VMware vSphere infrastructure using Infrastructure as Code (IaC) and GitOps practices.

## Prerequisites

- VMware vSphere (ESXi + vCenter) environment
- Ubuntu 24.04 VM template with cloud-init support
- GitHub account with repository access
- Self-hosted GitHub Actions runner with vCenter network access

## Project Structure

```
.
├── .github/
│   └── workflows/
│       ├── ci.yml          # Automatic plan on push/PR
│       ├── apply.yml       # Manual apply workflow
│       └── destroy.yml     # Manual destroy workflow
├── main.tf                  # Terraform configuration
├── variables.tf             # Variable definitions
├── outputs.tf               # Output values
├── terraform.tfvars.example # Example variables file
├── AGENTS.md                # Project documentation
└── README.md                # This file
```

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/terraform-linux-lab.git
cd terraform-linux-lab
```

### 2. Configure GitHub Secrets

Add the following secrets to your GitHub repository:

**vCenter Configuration:**
- `VCENTER_SERVER` - vCenter server IP or FQDN
- `VCENTER_USERNAME` - vCenter username
- `VCENTER_PASSWORD` - vCenter password
- `VCENTER_INSECURE` - (optional) Set to 'true' to disable SSL verification

**Infrastructure Configuration:**
- `DATACENTER` - vCenter datacenter name
- `CLUSTER` - vCenter cluster name
- `ESXI_HOST` - ESXi host name
- `NETWORK_NAME` - Network name
- `DATASTORE` - Datastore name
- `TEMPLATE_NAME` - Ubuntu template name

**VM Configuration (defaults):**
- `CPU_COUNT` - Number of vCPUs (default: 2)
- `MEMORY_MB` - Memory in MB (default: 4096)
- `DISK_SIZE_GB` - Disk size in GB (default: 60)
- `THIN_PROVISIONED` - Enable thin provisioning (default: true)
- `IPV4_NETMASK` - IPv4 netmask (e.g., "24")
- `IPV4_GATEWAY` - IPv4 gateway
- `DOMAIN` - Domain name

### 3. Create Ubuntu Template

1. Install Ubuntu 24.04 on a VM
2. Install VMware Tools: `sudo apt install open-vm-tools`
3. Install cloud-init: `sudo apt install cloud-init cloud-initramfs-growroot`
4. Ensure SSH is enabled and configured
5. Convert VM to template in vCenter

### 4. Create a Virtual Machine

#### Option A: Local Execution

```bash
# Copy example variables file
cp terraform.tfvars.example terraform.tfvars

# Edit terraform.tfvars with your values
nano terraform.tfvars

# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Apply changes
terraform apply
```

#### Option B: GitHub Actions

1. Push your code to GitHub
2. Go to **Actions** tab
3. Select **Terraform Apply** workflow
4. Click **Run workflow**
5. Enter VM name and IP address
6. Click **Run workflow**

### 5. Destroy a Virtual Machine

#### Local Execution

```bash
terraform destroy
```

#### GitHub Actions

1. Go to **Actions** tab
2. Select **Terraform Destroy** workflow
3. Click **Run workflow**
4. Enter VM name to destroy
5. Click **Run workflow**

## Workflow Details

### CI Pipeline (ci.yml)

- Triggers on every push and pull request to main/master branch
- Runs `terraform init`, `terraform validate`, and `terraform plan`
- Automatically validates infrastructure changes

### Apply Workflow (apply.yml)

- Manual trigger required
- Prompts for VM name and IP address
- Creates VM using `terraform apply`

### Destroy Workflow (destroy.yml)

- Manual trigger required
- Prompts for VM name
- Removes VM using `terraform destroy`

## Security Best Practices

- Never commit `terraform.tfvars` to version control
- Use `.gitignore` to exclude state files and secrets
- Store all sensitive data in GitHub Secrets
- Use a separate `.tfvars` file for local testing (ignored by git)
- Enable least-privilege access for vCenter credentials

## Troubleshooting

### State File Issues

The Terraform state file is stored locally at `./terraform.tfstate`. If you encounter issues:

```bash
# Refresh state
terraform refresh

# Import existing resources
terraform import vsphere_virtual_machine.vm <vm-id>
```

### Permission Errors

Ensure your GitHub self-hosted runner has network access to vCenter and sufficient permissions.

### VM Customization

If VM customization fails, ensure your template has cloud-init properly configured and the correct OS type selected in vCenter.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is provided as-is for educational purposes.
