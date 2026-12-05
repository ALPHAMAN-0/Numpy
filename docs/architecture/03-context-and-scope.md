# 3. Context and scope

## Business context

The repository is a learning and development setup for Python and NumPy. It has no users
data, no service and no paying customers in the code. The business purpose is stated only in
[README.md](../../README.md): a ready-to-use environment that needs nothing installed on the
computer except Docker and VS Code.

| Partner | Input | Output |
|---------|-------|--------|
| Developer | Edits code, runs scripts, adds packages | Python output, notebooks |
| Package index (pip) | Package downloads (numpy, ipykernel and others) | Installed packages in the container |
| Image registry (Microsoft base image) | Base Python 3.13 image | Base layer for the build |

## Technical context

```mermaid
flowchart LR
    Dev["Developer"]
    VSCode["VS Code with Dev Containers"]
    Docker["Docker Desktop on host"]
    Container["Container Python-Dev"]
    Base["Base image python 3.13 Debian"]
    PyPI["pip package index"]
    Repo["Numpy folder on host"]
    Dev -- "edits and runs" --> VSCode
    VSCode -- "reopens folder in" --> Container
    Docker -- "runs" --> Container
    Base -- "used by docker build" --> Docker
    PyPI -- "pip install at build time" --> Container
    Repo <-- "bind mount" --> Container
```

| Channel | Technology |
|---------|------------|
| Editor to container | VS Code Dev Containers extension |
| Build and run | Docker, using [.devcontainer/Dockerfile](../../.devcontainer/Dockerfile) |
| Packages | pip, reading [requirements.txt](../../requirements.txt) |
| Code access | Bind mount of the project folder into the container |
