terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.127.0"
    }
  }
}

provider "proxmox" {
  endpoint = var.proxmox_endpoint
}

resource "proxmox_virtual_environment_vm" "demo" {
  name      = "stackweaver-proxmox-demo"
  node_name = var.node_name
  vm_id     = var.vm_id
  started   = true

  clone {
    vm_id = var.template_vm_id
    full  = false
  }

  agent {
    enabled = true
    wait_for_ip {
      ipv4 = true
    }
  }

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
  }

  initialization {
    datastore_id = var.cloud_init_datastore
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
    user_account {
      username = "deploy"
      keys     = [var.ssh_public_key]
    }
  }
}

locals {
  guest_ipv4_addresses = try(
    proxmox_virtual_environment_vm.demo.ipv4_addresses[
      index(proxmox_virtual_environment_vm.demo.network_interface_names, var.guest_interface)
    ], []
  )
}

output "ansible_inventory" {
  precondition {
    condition     = length(local.guest_ipv4_addresses) == 1
    error_message = "The selected guest interface must report exactly one IPv4 address."
  }
  value = yamlencode({
    all = {
      children = {
        provisioned_lab = {
          hosts = {
            (proxmox_virtual_environment_vm.demo.name) = {
              ansible_host = one(local.guest_ipv4_addresses)
              ansible_user = "deploy"
            }
          }
        }
      }
    }
  })
}
