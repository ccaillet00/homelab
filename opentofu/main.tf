resource "proxmox_virtual_environment_vm" "iso_vm" {
  name      = "manual-vm-01"
  node_name = "pve1"

  cpu {
    cores = 2
  }

  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = "local"
    interface    = "scsi0"
    size         = 30
  }

  cdrom {
    file_id = "nas:iso/ubuntu-26.04-desktop-amd64.iso" 
  }

  network_device {
    bridge = "vmbr0"
  }
}

resource "proxmox_virtual_environment_vm" "windows_server_vm" {
  name      = "windows-server-2025"
  node_name = "pve2"

  cpu {
    cores = 4
    type = "host"
  }

  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = "local"
    interface    = "scsi0"
    size         = 60
    ssd          = true
  }

  cdrom {
    file_id = "nas:iso/de-de_windows_server_2025_x64_dvd_5282a882.iso"
  }

  tpm_state {
    datastore_id = "local"
    version = "v2.0"
  }

  network_device {
    bridge = "vmbr0"
  }

  efi_disk {
    datastore_id = "local"
    file_format = "raw"
    pre_enrolled_keys = "true"
    type = "4m"
  }

  scsi_hardware = "virtio-scsi-pci"
}

resource "proxmox_virtual_environment_vm" "windows_11_vm" {
  name      = "windows-11"
  node_name = "pve1"

  cpu {
    cores = 4
    type = "host"
  }

  memory {
    dedicated = 8192
  }

  operating_system {
    type = "win11"
  }

  bios = "ovmf"

  disk {
    datastore_id = "local"
    interface    = "scsi0"
    size         = 80
    ssd          = true
  }

  cdrom {
    file_id = "nas:iso/de-de_windows_11_consumer_editions_version_25h2_x64_dvd_d619edf8.iso"
    interface = "ide2"
  }

  network_device {
    bridge = "vmbr0"
    model = "virtio"
  }

  efi_disk {
    datastore_id = "local"
    file_format = "raw"
    pre_enrolled_keys = "true"
    type = "4m"
  }

  tpm_state {
    datastore_id = "local"
    version = "v2.0"
  }

  scsi_hardware = "virtio-scsi-pci"

  boot_order = [ "ide2", "scsi0" ]

  machine = "q35"
}