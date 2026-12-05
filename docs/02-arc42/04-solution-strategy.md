# 4. Solution strategy

The design uses a containerised Python environment, with the packages baked into the image and
one virtual environment kept first on PATH.

| Goal or problem | Approach | Decision |
|-----------------|----------|----------|
| Same environment on every machine, and a clean host | Docker dev container, built from `.devcontainer/Dockerfile` | [ADR-0002](../04-adr/0002-use-docker-dev-container.md) |
| A Python 3.13 base that works with VS Code | `FROM mcr.microsoft.com/devcontainers/python:3.13`, plus `build-essential` and `pkg-config` from apt | [ADR-0003](../04-adr/0003-python-3-13-devcontainer-base-image.md) |
| Packages present from the first start, and a one-file change to add one | `requirements.txt` copied and installed during the image build | [ADR-0004](../04-adr/0004-bake-requirements-into-image.md) |
| `python` and `pip` always mean the project venv | Venv at `/opt/venv`, set first on PATH in the Dockerfile, a profile script and `remoteEnv.PATH` | [ADR-0005](../04-adr/0005-venv-at-opt-venv-first-on-path.md) |
| Decisions stay reviewable next to the code | MADR records in `docs/04-adr/` | [ADR-0001](../04-adr/0001-use-markdown-architectural-decision-records.md) |

## How the quality goals are met

- **Usability (NFR-04):** the devcontainer config lets VS Code build and open the environment in
  one step.
- **Reliability (NFR-01, NFR-03):** PATH is set in three places, and project files live on the
  host through a bind mount.
- **Security (NFR-05):** pip runs as the `vscode` user into `/opt/venv`, not into system Python.
- **Portability (NFR-02):** the base image is multi-architecture (README claim); not tested here.

The quality goals are listed in [§1](01-introduction-and-goals.md). The scenarios are in
[§10](10-quality-requirements.md).

## Decomposition

One container, the Dev Container, and one folder, the Project Folder. The structure is in
[§5](05-building-block-view.md) and [C4 Level 2](../03-c4-model/02-container.md).

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
`.devcontainer/venv-path.sh`, `requirements.txt`, `README.md`
