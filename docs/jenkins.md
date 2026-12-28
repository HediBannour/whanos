# Whanos Jenkins Infrastructure — Technical Summary

This document describes how to set up and run jenkins for the project **whanos**.


## 1. Prerequisites

- Docker **20.10+** and Docker Compose **v2.0+**  
- Internet access to download images and plugins  
- Access to Whanos base images under `../images/`


## 2. Architecture Overview

The Whanos Jenkins infrastructure is composed of two main services:

| Service | Description |
|----------|--------------|
| **jenkins** | Automates builds, detects languages, builds Docker images, and deploys applications. |
| **registry** | Local Docker registry (port `5000`) used for storing Whanos base and project images. |


## 3. Repository Structure

├── Dockerfile # Jenkins image
├── docker-compose.yml setup docker and all
├── jenkins.yml # Jenkins configuration
├── job_dsl.groovy # whanos jobs
├── language.sh # Script to detect project language
├── whanos.sh # Script to build projects
├── plugins.txt # List of required Jenkins plugins

## 4. Building and Launching Jenkins

From the `jenkins/` directory:

```bash
ADMIN_PASSWORD=choose-a-password docker compose up -d --build

```

Jenkins then answers on http://localhost:8080, with the user `admin`.

To stop it:

```bash
docker compose down
```
