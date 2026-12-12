# Infraestructura Automatizada con Terraform y Ansible (Nginx en Ubuntu)

Proyecto de portfolio que documenta el aprovisionamiento declarativo y la configuración automatizada de un servidor web **Nginx** sobre una máquina virtual **Ubuntu** en **VirtualBox** (`172.20.50.200`), administrada desde un equipo anfitrión **Windows 11**.

## Arquitectura y entorno
- **Host anfitrión:** Windows 11 con Terraform y Git.
- **VM Ubuntu (VirtualBox):** `172.20.50.200` (usuario `vicente`), red en modo puente, cortafuegos **UFW** activo (`OpenSSH` y `Nginx HTTP` permitidos) y **Ansible** ejecutándose en la VM.
- **Servicio web:** **Nginx** activo y habilitado al arranque con página HTML personalizada en `/var/www/html/index.html`.

## Estructura del proyecto
- `terraform/`: `main.tf`, `variables.tf` y `outputs.tf`.
- `ansible/`: `inventory.ini` y `playbook.yml`.
- `.gitignore` y `README.md`.

## Despliegue y verificación
1. **Terraform:** `terraform init`, `terraform validate` y `terraform apply`.
2. **Ansible:** `ansible-playbook -i inventory.ini playbook.yml -K`.
3. **Verificación:** `systemctl is-active nginx`, `sudo ufw status` y apertura de `http://172.20.50.200` en el navegador.
