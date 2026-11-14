# Whanos Ansible Deployment — Technical Summary

This document explains how to deploy the **Whanos infrastructure** (Jenkins + Registry) automatically using **Ansible**.

---

## 1. Prerequisites

- **Ansible 2.12+**
- **Python 3** with `pip`
- **Docker and Docker Compose** installed
- Access to the Whanos **images/**
- Internet connection

---

## 2. Repository Structure

deploy.yml # playbook to deploy Jenkins + Registry
ansible.cfg # Ansible configuration file
inventory/hosts.yml # Inventory definition (localhost)


---

## 3. Overview

This playbook deploys a **local Whanos infrastructure** containing:

| Component | Description |
|------------|-------------|
| **Jenkins** | CI/CD engine building and deploying Whanos projects |
| **Docker Registry** | Private image registry accessible at `localhost:5000` |
| **Whanos Images** | Mounted at `/opt/whanos/images/` |

---


## 4. Deploy the infrastructure


```bash
cd ansible/
ansible-playbook deploy.yml
```

