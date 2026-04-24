# Automated Linux User Onboarding & SSH Hardening with Ansible
# Automated Linux User Onboarding & SSH Hardening with Ansible
# 

This project provisions Linux users, enforces SSH security settings, and manages sudo access across multiple servers from one Ansible control node.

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
        ├── handlers/
        │   └── main.yml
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

```bash
ansible-playbook playbook.yml
```

## Safe local syntax test

If you only want to validate the playbook structure locally, use:

```bash
ansible-playbook -i inventory-local.ini playbook.yml --syntax-check
```


