variable "vm_name" {
  description = "Nombre identificador de la máquina virtual Ubuntu"
  type        = string
  default     = "ubuntu-nginx-vm"
}

variable "vm_ip" {
  description = "Dirección IPv4 asignada a la máquina virtual Ubuntu"
  type        = string
  default     = "172.20.50.200"
}

variable "ssh_user" {
  description = "Usuario SSH configurado en la máquina virtual"
  type        = string
  default     = "vicente"
}
