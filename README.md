# Automated Linux User Onboarding & Access Management with Ansible

This project provisions Linux users and manages access across multiple servers from one Ansible control node.

## What it does

- Creates Linux users with home directories and login shells
- Creates and assigns Linux groups
- Installs SSH public keys for key-based access
- Grants or removes sudo access based on user policy

## Project structure

```text
ansible-user-onboarding/
├── ansible.cfg
├── group_vars/
│   ├── all.yml
│   └── local_test.yml
├── inventory-local.ini
├── inventory.ini
├── playbook.yml
├── README.md
└── roles/
    └── user_onboarding/
        ├── tasks/
        │   └── main.yml
        └── templates/
            └── sudoers.j2
```

## Requirements

- Ansible installed on the control node
- SSH access to target Linux servers
- Privilege escalation rights on managed hosts
- The `ansible.posix` collection installed:

```bash
ansible-galaxy collection install ansible.posix
```

## Inventory

Update `inventory.ini` with your Linux server IPs, SSH user, and SSH private key path.

## Variables

Edit `group_vars/all.yml` to define:

- Usernames
- Groups
- Default shells
- SSH public keys
- Whether sudo access is allowed

## Run the project

```bash
ansible-playbook playbook.yml
```

## Safe local syntax test

If you only want to validate the playbook structure locally, use:

```bash
ansible-playbook -i inventory-local.ini playbook.yml --syntax-check
```
