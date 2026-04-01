resource "proxmox_vm_qemu" "gitlab" {
  vmid      = 180              # уникальный ID виртуальной машины в Proxmox
  name      = "gitlab"         # имя ВМ в интерфейсе Proxmox
  target_node = "pve"      # имя ноды кластера, на которой создаётся ВМ
  agent     = 1                # включаем QEMU Guest Agent
  cpu { cores = 2}              # количество ядер CPU
  memory    = 2048             # RAM в МБ (8 ГБ)
  boot      = "order=scsi0"    # порядок загрузки — с диска scsi0
  clone     = "Ubuntu-24.04"   # имя шаблона, с которого клонируем ВМ
  full_clone = true            # полное клонирование (не linked clone)
  scsihw    = "virtio-scsi-single" # тип SCSI-контроллера
  vm_state  = "running"        # состояние ВМ после создания — запущена
  automatic_reboot = true      # автоматическая перезагрузка при изменении конфига

  cicustom  = "vendor=local:snippets/qemu-guest-agent.yml"
  ciupgrade = true             # обновить пакеты при первом старте
  nameserver = ""              # DNS-сервер (оставляем пустым = берётся от шлюза)
  ipconfig0 = "ip=192.168.0.180/24,gw=192.168.0.1" # статический IP и шлюз
  skip_ipv6 = true             # отключаем IPv6
  ciuser    = "vadim"           # имя пользователя внутри ВМ
  cipassword = "1"             # пароль пользователя (для продакшена использовать только SSH-ключи)
  sshkeys   = var.ssh_key      # SSH-ключ из переменной для авторизации

  # lifecycle {
  #   prevent_destroy = true
  # }

  serial {
    id = 0
  }

  disks {
    scsi {
      scsi0 {
        disk {
          storage = "local-lvm"
          size    = "32G"
        }
      }
    }
    ide {
      ide2 {
        cloudinit {
          storage = "local-lvm"
        }
      }
    }
  }

  network {
    id     = 0
    bridge = "vmbr0"
    model  = "virtio"
  }
}