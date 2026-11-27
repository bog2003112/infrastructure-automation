terraform {
  required_version = ">= 1.5"
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "server_ip" {
  type    = string
  default = "127.0.0.1"
}

variable "ssh_user" {
  type = string
}

resource "local_file" "inventory" {
  filename = "${path.module}/../ansible/inventory.ini"
  content  = "[web]\n${var.server_ip} ansible_user=${var.ssh_user}\n"
}
