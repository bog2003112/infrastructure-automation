# Infrastructure automation

Terraform generates an inventory file for an existing Ubuntu VM. Ansible installs and configures Nginx over SSH.

## Run

Requirements: Terraform, Ansible, an Ubuntu VM with SSH access and sudo privileges.

```bash
terraform -chdir=terraform init
terraform -chdir=terraform apply -var='server_ip=192.168.56.10' -var='ssh_user=ubuntu'
ansible-playbook -i ansible/inventory.ini ansible/site.yml --ask-become-pass
```

Replace the example address and username. Run the playbook twice to check idempotence. Terraform only manages the local inventory, not the VM itself.

## Русский

Стенд автоматизации настройки Ubuntu. Terraform формирует inventory, Ansible устанавливает Nginx, копирует страницу и проверяет HTTP. Виртуальную машину необходимо подготовить отдельно.
