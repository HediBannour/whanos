# Whanos

A DevOps infrastructure around Jenkins: a job watches a Git repository, detects its language, builds a Docker image and pushes it to a private registry.

- **Team:** 2 students
- **My part:** the ten Dockerfiles for five languages (C, Java, JavaScript, Python, Befunge: a base and a standalone image each), and their documentation.

Documentation: [Docker images](docs/docker_image.md) · [Jenkins](docs/jenkins.md) · [Ansible](docs/ansible.md)

## Try the images

Requirements: Docker.

```sh
./tests.sh          # builds and runs a small program in each of the five languages
./tests.sh python   # only one of them
```

The programs are in [examples/](examples).

## Run Jenkins and the registry

```sh
cd jenkins
ADMIN_PASSWORD=choose-a-password docker compose up --build
```

Then open http://localhost:8080 and log in as `admin`. The job `link-project` adds a repository. Jenkins drives the Docker of the host: link only repositories that you trust.

## Corrected after the project

In December 2026 the C, Java and Python images were built and run again, and these points were corrected:

- the Java images, whose official base image (`openjdk`) no longer exists;
- the Befunge images, which no longer compiled with the latest Debian;
- the Jenkins image, which mixed two versions of Debian;
- the password `admin`, which was written in the files: you now choose it at launch;
- Jenkins and the registry only listen on the local machine.

## Known limits

- The corrected Befunge and Jenkins images have not been built again yet.
- The deployment on Kubernetes is not in this repository. When a project has a `whanos.yml`, `whanos.sh` only sends it to a service on port 3030.
- `ansible/deploy.yml` is the first version of the installation, for a machine used only for Whanos: it replaces `/etc/docker/daemon.json` and the containers named `jenkins` and `docker-registry`, and starts Jenkins without the jobs.

---

School project at Epitech (France). More projects: [hedibannour.com](https://hedibannour.com/projects/)
