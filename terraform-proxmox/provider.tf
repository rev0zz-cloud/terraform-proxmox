# Секция установки провайдера
terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "3.0.2-rc07"
    }
  }
}

# Секция подключения к кластеру/ноде
provider "proxmox" {
  pm_tls_insecure = true
  pm_api_url      = "https://192.168.0.50:8006/api2/json"
  pm_password     = var.password  
  pm_user         = "root@pam"
}