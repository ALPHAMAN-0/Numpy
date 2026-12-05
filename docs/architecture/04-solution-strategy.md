# 4. Solution strategy

The main choices, each with its decision record:

| Choice | What the code does | Decision |
|--------|--------------------|----------|
| Containerised dev environment | Docker image, built from the Dockerfile | [ADR-0002](../adr/0002-use-docker-dev-container.md) |
| Python 3.13 on a Microsoft devcontainer base | Dockerfile starts FROM mcr.microsoft.com/devcontainers/python:3.13 | [ADR-0003](../adr/0003-python-3-13-devcontainer-base-image.md) |
| Packages baked into the image | requirements.txt copied and installed during the build | [ADR-0004](../adr/0004-bake-requirements-into-image.md) |
| Virtual environment first on PATH | venv at /opt/venv, set in three places | [ADR-0005](../adr/0005-venv-at-opt-venv-first-on-path.md) |
| Records of decisions | ADR folder in this repository | [ADR-0001](../adr/0001-record-architecture-decisions.md) |

Achieving the quality goals in [section 10](10-quality-requirements.md): the image gives
isolation and reproducible setup. The docs give the design view.
