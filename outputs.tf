output "vm_name" {
  value = vsphere_virtual_machine.vm.name
}

output "vm_ip_address" {
  value = var.ipv4_address
}

output "vm_id" {
  value = vsphere_virtual_machine.vm.id
}
