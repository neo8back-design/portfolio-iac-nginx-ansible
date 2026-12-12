output "target_vm_name" {
  description = "Nombre de la VM objetivo"
  value       = var.vm_name
}

output "target_vm_ip" {
  description = "IP de la VM objetivo para Ansible"
  value       = var.vm_ip
}

output "ssh_command" {
  description = "Comando SSH de referencia hacia la VM"
  value       = "ssh ${var.ssh_user}@${var.vm_ip}"
}
