variable "vcenter_server" {
  description = "vCenter server IP or FQDN"
  type        = string
}

variable "vcenter_username" {
  description = "vCenter username"
  type        = string
  sensitive   = true
}

variable "vcenter_password" {
  description = "vCenter password"
  type        = string
  sensitive   = true
}

variable "vcenter_insecure" {
  description = "Disable SSL verification"
  type        = bool
  default     = true
}

variable "datacenter" {
  description = "vCenter datacenter name"
  type        = string
}

variable "cluster" {
  description = "vCenter cluster name"
  type        = string
}

variable "esxi_host" {
  description = "ESXi host name"
  type        = string
}

variable "network_name" {
  description = "Network name"
  type        = string
}

variable "datastore" {
  description = "Datastore name"
  type        = string
}

variable "template_name" {
  description = "VM template name"
  type        = string
}

variable "vm_name" {
  description = "Name of the VM to create"
  type        = string
}

variable "cpu_count" {
  description = "Number of vCPUs"
  type        = number
  default     = 2
}

variable "memory_mb" {
  description = "Memory in MB"
  type        = number
  default     = 4096
}

variable "disk_size_gb" {
  description = "Disk size in GB"
  type        = number
  default     = 60
}

variable "thin_provisioned" {
  description = "Thin provisioned disk"
  type        = bool
  default     = true
}

variable "ipv4_address" {
  description = "Static IPv4 address"
  type        = string
}

variable "ipv4_netmask" {
  description = "IPv4 netmask"
  type        = string
}

variable "ipv4_gateway" {
  description = "IPv4 gateway"
  type        = string
}

variable "domain" {
  description = "Domain name"
  type        = string
}
