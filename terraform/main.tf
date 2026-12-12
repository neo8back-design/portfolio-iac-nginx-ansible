terraform {
  required_version = ">= 1.5.0"
}

locals {
  target_host = {
    name     = var.vm_name
    ip       = var.vm_ip
    ssh_user = var.ssh_user
  }
}

resource "terraform_data" "vm_target" {
  input = local.target_host
}
