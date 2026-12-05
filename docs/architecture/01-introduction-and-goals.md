# 1. Introduction and goals

## Purpose

The repository gives a ready-to-use Python 3.13 and NumPy development environment. It runs
in Docker and opens in VS Code ([README.md](../../README.md)). Code and project files stay on
the host. Python and the packages live in the container.

## Key features

- Docker image with Python 3.13 in a virtual environment at /opt/venv
  ([.devcontainer/Dockerfile](../../.devcontainer/Dockerfile)).
- NumPy and ipykernel preinstalled from [requirements.txt](../../requirements.txt).
- VS Code Dev Containers setup with Python and Jupyter extensions
  ([.devcontainer/devcontainer.json](../../.devcontainer/devcontainer.json)).
- Smoke-test script [hello_numpy.py](../../hello_numpy.py).
- Terminal use without VS Code: `docker build` and `docker run`.

## Top quality goals

1. **Easy setup.** A user needs only Docker and VS Code (README).
2. **Isolation.** Python and packages do not touch the host (README).
3. **Reproducible image.** Packages in requirements.txt are baked into the image at build time.
4. **Portability.** Works on arm64 and x86_64 hosts (README claim, not tested here).

## Stakeholders

| Role | Interest |
|------|----------|
| Learners and developers using NumPy | A working environment with one command or one click |
| Repository maintainers (ALPHAMAN-0) | Keeping the image, the config and the docs correct |
