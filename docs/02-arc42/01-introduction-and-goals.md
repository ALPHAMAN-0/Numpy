# 1. Introduction and goals

The repository is a ready-to-use Python 3.13 and NumPy development environment. It runs in Docker
and opens in VS Code. The project folder stays on the host, and Python and the packages live in
the container.

## Requirements overview

- Docker image with Python 3.13 in a virtual environment at `/opt/venv`
  (`.devcontainer/Dockerfile`).
- NumPy and ipykernel preinstalled from `requirements.txt`.
- VS Code Dev Containers setup, with Python, Pylance, debugger and Jupyter extensions
  (`.devcontainer/devcontainer.json`).
- Jupyter notebooks and debugging work in the container.
- Terminal use without VS Code: `docker build` and `docker run`.
- Example script `hello_numpy.py` that checks the setup.

The full list, with IDs, sources and status, is in the [RTM](../05-rtm/README.md#functional-requirements)
(FR-01 to FR-09) and the [non-functional part](../05-rtm/README.md#non-functional-requirements)
(NFR-01 to NFR-05).

## Quality goals

| Priority | Quality goal | Motivation |
|----------|--------------|------------|
| 1 | Usability | A new user needs only Docker and VS Code (README). NFR-04 ([RTM](../05-rtm/README.md#non-functional-requirements)) |
| 2 | Reliability | A terminal always uses the project's Python, and project files survive a rebuild (`CLAUDE.md`, README). NFR-01, NFR-03 ([RTM](../05-rtm/README.md#non-functional-requirements)) |
| 3 | Security | Host Python and packages stay untouched, so pip installs happen in the container (`.devcontainer/Dockerfile`, inferred from the design). NFR-05 ([RTM](../05-rtm/README.md#non-functional-requirements)) |
| 4 | Portability | Works on arm64 and x86_64 hosts (README claim, not tested here). NFR-02 ([RTM](../05-rtm/README.md#non-functional-requirements)) |

## Stakeholders

| Role | Expectation |
|------|-------------|
| Learner or developer using NumPy | A working environment with one command or one click |
| Maintainer | Keeps the image, the config and the docs correct |
| AI coding assistant | Reads `CLAUDE.md` and `ARCHITECTURE.md` before it changes the structure |

**Evidence:** `README.md`, `CLAUDE.md`, `ARCHITECTURE.md`, `.devcontainer/devcontainer.json`,
`.devcontainer/Dockerfile`
