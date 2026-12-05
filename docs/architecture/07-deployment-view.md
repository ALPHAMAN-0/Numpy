# 7. Deployment view

Not applicable: there is no production deployment. The repository is a local dev environment.
The "deployment" is the image built on the developer's machine.

## Build and run

| Step | Command or action | Config file |
|------|-------------------|-------------|
| Build (VS Code) | Dev Containers: Reopen in Container | `.devcontainer/devcontainer.json` |
| Build (terminal) | `docker build -f .devcontainer/Dockerfile -t python-dev .` | `.devcontainer/Dockerfile` |
| Run (terminal) | `docker run -it --rm -v "$PWD":/workspace -w /workspace python-dev bash` | none |
| Rebuild after changes | Dev Containers: Rebuild Container | `requirements.txt`, `.devcontainer/Dockerfile` |

## Environment variables named in the config

| Name | Where set | Purpose |
|------|-----------|---------|
| VIRTUAL_ENV | `.devcontainer/Dockerfile` | Points at the venv at /opt/venv |
| PATH | `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json` | Puts the venv first |
| VSCode interpreter setting | `.devcontainer/devcontainer.json` (`python.defaultInterpreterPath`) | Selects /opt/venv/bin/python |

No secret values are used. The repository needs no credentials to build.

## Image facts from the README

- The first build downloads about 1.9 GB (README claim, not measured here).
- The container user is `vscode` (`.devcontainer/devcontainer.json`).
