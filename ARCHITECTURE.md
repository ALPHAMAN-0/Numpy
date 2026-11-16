---
tags: [architecture, Numpy]
---

## Stack
- Python 3.13 in a virtual environment at `/opt/venv` — `.devcontainer/Dockerfile`
- Base image `mcr.microsoft.com/devcontainers/python:3.13` (Debian) + `build-essential`, `pkg-config` — `.devcontainer/Dockerfile`
- Python packages: `numpy`, `ipykernel` — `requirements.txt`
- Runtime: Docker; editor integration: VS Code Dev Containers — `.devcontainer/devcontainer.json`
- No application code yet; `hello_numpy.py` is a smoke-test script

## Directory map
| path | what lives there |
|---|---|
| `/` | `requirements.txt`, `hello_numpy.py`, docs (`README.md`, `ARCHITECTURE.md`, `CLAUDE.md`, component notes) |
| `.devcontainer/` | `Dockerfile` (image) and `devcontainer.json` (VS Code container config) |

## Diagram
```mermaid
flowchart TD
    DevContainer -->|installs requirements.txt, mounts| Repo_Root
```

## Component index
- [[DevContainer]] — Docker image + VS Code config that provides the Python environment
- [[Repo_Root]] — the workspace: Python packages list and project code

## Entry points
- Dev (VS Code): Dev Containers: Reopen in Container — `.devcontainer/devcontainer.json`
- Dev (terminal): `docker build -f .devcontainer/Dockerfile -t python-dev .` then `docker run -it --rm -v "$PWD":/workspace -w /workspace python-dev bash`
- Smoke test: `python hello_numpy.py`
- Prod: none — TODO: verify (no deployable code)

## Conventions
- Image name lowercase `python-dev`; container name `Python-Dev` (`runArgs` in `.devcontainer/devcontainer.json`)
- Container user `vscode`; workspace mounted at `/workspaces/Numpy`
- `/opt/venv/bin` is first on `PATH` everywhere: `ENV PATH` (`.devcontainer/Dockerfile`), `/etc/profile.d/zz-venv.sh` for login shells (`.devcontainer/venv-path.sh`), `remoteEnv.PATH` for VS Code (`.devcontainer/devcontainer.json`)
- Python packages declared in `requirements.txt`, one per line, unpinned

## Where things go
- New permanent Python package: add to `requirements.txt` → Rebuild Container
- New system (apt) package: add to the `apt-get install` line in `.devcontainer/Dockerfile` → Rebuild Container
- New VS Code extension or setting for the container: `customizations.vscode` in `.devcontainer/devcontainer.json`
- New Python code: repo root (or a package folder at root); run with `python <file>.py`
