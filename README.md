# Whanos

A DevOps infrastructure that builds and deploys applications automatically: Jenkins detects the language of a repository, builds a Docker image, pushes it to a registry and deploys it. Ansible installs Jenkins and the registry.

- **Team:** 2 students
- **My part:** the ten Dockerfiles for five languages (C, Java, JavaScript, Python, Befunge: a base and a standalone image each), and their documentation.

Documentation: [Docker images](docs/docker_image.md) · [Jenkins](docs/jenkins.md) · [Ansible](docs/ansible.md)

## Run

Requirements: Ansible and a target host with Docker.

```sh
cd ansible/
ansible-playbook deploy.yml
```

Build a base image by hand, e.g.: `docker build -t whanos-c - < images/c/Dockerfile.base`

---

School project at Epitech (France). More projects: [hedibannour.com](https://hedibannour.com/#projects)
