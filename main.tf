# ресурс виртуальной машины
resource "proxmox_vm_qemu" "lab_vm" {
  vmid = 200 # id вм
  name = "lab-vm-terraform" # имя вм
  target_node = "Kozhevnikov" # имя ноды Proxmox, на которой будет создана вм

  agent = 1 # включить QEMU Guest Agent
  cores = 2 # количество CPU ядер
  memory = 4096 # объем оперативной памяти
  boot = "order=scsi0" # порядок загрузки дисков

  clone = "ubuntu-2204-cloudinit" # имя шаблона, из которого будет клоинрована вм

  full_clone = true # полное клонирование
  scsihw = "virtio-scsi-single" # тип SCSI контроллера для диска
  vm_state = "running" # состояние машины после создания

  ipconfig0 = "ip=dhcp" # тип конфигурации сети
  ciuser = "valeriy" # имя пользователя по умолчанию
  cipassword = "27085436" # пароль для пользователя по умолчанию
  sshkeys = var.ssh_key # публичный ssh-ключ для подключения

  #конфигурация дисков
  disks {
    # конфигурация основного системного диска
    scsi {
      scsi0 {
        disk {
          storage = "local-lvm" #хранилище для диска
          size = "20G" # объем диска
        }
      }
    }

    # диск для cloud-init данных
    ide {
      ide2 {
        cloudinit {
          storage = "local-lvm" #хранилище для cloud-init диска
        }
      }
    }
  }

  # конфигурация сети
  network {
    id = 0 # id сетевого интерфейса
    bridge = "vmbr0" # использовать сетевой мост Poxmox
    model = "virtio" # модель сетевой карты
  }
}