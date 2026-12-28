
# Whanos Docker Images — Technical Summary

This document describes how to build and use Whanos-compatible Docker images.

## 1. Prerequisites
- Docker 20.10 or newer
- Internet access for pulling official base images
- Repository containing one supported language (C, Java, JavaScript, Python, or Befunge)

---

## 2. Build the base images

Each Whanos base image must be buildable **without any application code** and only set up the required runtime environment.

```bash
# From the repository root
cd images/

docker build -t whanos-c - < c/Dockerfile.base
docker build -t whanos-java - < java/Dockerfile.base
docker build -t whanos-javascript - < javascript/Dockerfile.base
docker build -t whanos-python - < python/Dockerfile.base
docker build -t whanos-befunge - < befunge/Dockerfile.base
```

All base images must:
- Be based on an **official image** (e.g. `debian`, `maven`, `node`, `python`).
- Use **Bash** as the shell (`SHELL ["/bin/bash", "-c"]`).
- Work under `/app` as the default directory.
- Contain only what is necessary for execution.

---

## 3. Standalone images

Standalone images allow direct execution of applications without user-defined Dockerfiles.

```bash
# Example build (Python)
docker build -t whanos-python-standalone -f images/python/Dockerfile.standalone examples/python
```

Each standalone image must:
- Copy the `app/` directory into `/app/`.
- Install dependencies when applicable (e.g. `pip install`, `npm ci`, `mvn package`, `make`).
- Define the correct execution command.

| Language | Default command | Detection file | Base image name |
|-----------|-----------------|----------------|------------------|
| C | `./compiled-app` | `Makefile` | `whanos-c` |
| Java | `java -jar app.jar` | `pom.xml` in `app/` | `whanos-java` |
| JavaScript | `node .` | `package.json` | `whanos-javascript` |
| Python | `python -m app` | `requirements.txt` | `whanos-python` |
| Befunge | `cfunge app/main.bf` | `main.bf` | `whanos-befunge` |

---

## 4. Whanos-compatible repository structure

```
your-project/
├── app/                 # Application source code
│   └── ...
├── Makefile             # For C projects
├── requirements.txt     # For Python
├── package.json         # For JavaScript
├── pom.xml              # For Java (inside app/)
├── whanos.yml           # Optional deployment settings
└── Dockerfile           # Optional user customization
```

---

## 5. Deployment configuration (whanos.yml)

When a `whanos.yml` file exists at the repository root, `whanos.sh` sends it with the name of the image to a deployment service on port 3030. That service, which talks to Kubernetes, is not in this repository.

```yaml
deployment:
  replicas: 2
  resources:
    limits:
      memory: "512Mi"
      cpu: "500m"
  ports:
    - 8080
```

---

## 6. Summary and best practices

- **Base images**: buildable without application code.
- **Standalone images**: copy `/app` and execute according to the language rules.
- **Official images only**: do not use third-party bases.
- **Clean images**: remove temporary build data and unnecessary packages.
- **Follow the directory structure** required by Whanos for automatic detection.
