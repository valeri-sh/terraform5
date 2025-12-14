# настройка terraform
terraform {
    # определение провайдера
    required_providers {
        # настройка провайдера proxmox
        proxmox = {
            source = "telmate/proxmox" # источник провайдера
            version = "3.0.2-rc05" # версия провайдера
        }
    }
}

#настройка Proxmox
provider "proxmox" {
    pm_tls_insecure = true # ращрешить TLS соединения по самоподписанным сертификатам
    pm_api_url = "https://127.0.0.1:8006/api2/json" #URL API Proxmox
    pm_password = var.proxmox_password #пароль пользователя Proxmox
    pm_user = "root@pam" # Имя пользователя Proxmox
}