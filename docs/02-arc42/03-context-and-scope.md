# 3. Context and scope

The system is a local development environment. It has no users data, no service and no paying
customers in the code. Its purpose is stated in the README: a ready-to-use environment that
needs nothing installed on the computer except Docker and VS Code.

## Business context

| Actor / partner | What it sends to the system | What it gets back |
|-----------------|-----------------------------|-------------------|
| Developer | Edits code, runs scripts, adds packages | Python output, notebooks, a working terminal |
| Python Package Index | Package downloads (numpy, ipykernel, and any others the developer installs) | Installed packages in the container |
| Microsoft Container Registry | Requests for the base image | The Python 3.13 base layer for the build |

## Technical context

| Interface | Protocol / format | Channel |
|-----------|-------------------|---------|
| Editor to container | VS Code Dev Containers extension | Docker API (VS Code reopens the folder in the container) |
| Build and run | Docker, using `.devcontainer/Dockerfile` | Docker API |
| Packages | pip, reading `requirements.txt` | HTTPS to the package index |
| System build tools | apt | HTTP(S) to the Debian repositories |
| Code access | Bind mount of the project folder | Docker volume mount |

The diagram is in [C4 Level 1: System Context](../03-c4-model/01-system-context.md).

## Scope

- **Inside the system:** the devcontainer config, the Dockerfile, the package list, the venv at
  `/opt/venv`, the PATH rules and the example script.
- **Outside the system:** Docker Desktop, VS Code and its extensions, the Microsoft base image,
  the package index and the Debian repositories. The system uses them but does not change them.
- **Not done here:** no application, no server, no database, no tests.

**Evidence:** `README.md`, `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
`requirements.txt`
