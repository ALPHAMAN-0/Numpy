# 2. Architecture constraints

## Technical constraints

| Constraint | Source |
|------------|--------|
| Docker must be running on the host | [README.md](../../README.md) |
| Base image is mcr.microsoft.com/devcontainers/python:3.13 (Debian) | [.devcontainer/Dockerfile](../../.devcontainer/Dockerfile) |
| Python 3.13 is the interpreter version | [.devcontainer/Dockerfile](../../.devcontainer/Dockerfile) |
| Editor integration uses the VS Code Dev Containers extension | [.devcontainer/devcontainer.json](../../.devcontainer/devcontainer.json) |
| Packages must install without sudo, so the venv is owned by the vscode user | [.devcontainer/Dockerfile](../../.devcontainer/Dockerfile) |

## Organisational constraints

Not applicable: the repository has no team process, release schedule or CI configuration.

## Conventions

- The Docker image name is lowercase `python-dev`. The container name is `Python-Dev`
  ([CLAUDE.md](../../CLAUDE.md)).
- Permanent packages go in requirements.txt, one per line, without version pins.
- /opt/venv/bin must stay first on PATH in three places (see [ADR-0005](../adr/0005-venv-at-opt-venv-first-on-path.md)).
- Git history before commit 847de51 contains removed files. Do not restore them ([CLAUDE.md](../../CLAUDE.md)).
