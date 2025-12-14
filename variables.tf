# Переменная для SSH-ключа
variable "ssh_key" {
    description = "My SSH public key"
    type        = string
    sensitive   = true
}

# Переменная для секрета токена
variable "proxmox_token_secret" {
  description = "Proxmox API token secret"
  type        = string
  sensitive   = true
}

# Переменная для пароля Proxmox
variable "proxmox_password" {
  description = "Proxmox user password"
  type        = string
  sensitive   = true
}