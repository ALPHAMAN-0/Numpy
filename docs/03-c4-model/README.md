# C4 model

The C4 model shows the architecture as maps at different zoom levels: first the whole system,
then its containers, then the parts inside one container. These pages are the single source
of the diagrams. [arc42](../02-arc42/README.md) links here instead of copying them.

| Level | Diagram | Shows | Page |
|-------|---------|-------|------|
| 1 | System Context | The environment as one box, its developer and the external systems | [01-system-context.md](01-system-context.md) |
| 2 | Container | The Dev Container and the Project Folder, and what they talk to | [02-container.md](02-container.md) |
| 3 | Component | The build recipe, venv, PATH script, config and smoke test inside the Dev Container | [03-component.md](03-component.md) |
| 4 | Code | Not applicable: the repository has no domain model | [04-code.md](04-code.md) |
| + | Deployment | Where the image and container run: the developer's computer | [05-deployment.md](05-deployment.md) |

## Legend

```mermaid
flowchart LR
    p(["<b>Person</b>"])
    s["<b>Software system</b><br/>this one"]
    c["<b>Container</b>"]
    k["<b>Component</b>"]
    x["<b>External system</b>"]
    d[("<b>Data store</b>")]
    classDef c4person fill:#08427b,stroke:#052e56,color:#ffffff
    classDef c4system fill:#1168bd,stroke:#0b4884,color:#ffffff
    classDef c4container fill:#438dd5,stroke:#2e6295,color:#ffffff
    classDef c4component fill:#85bbf0,stroke:#5d82a8,color:#000000
    classDef c4external fill:#999999,stroke:#6b6b6b,color:#ffffff
    class p c4person
    class s c4system
    class c,d c4container
    class k c4component
    class x c4external
```

Dark blue is a person, mid blue the system, light blue a container, light blue-grey a component,
grey an external system. A cylinder is a data store. The deployment page also uses a dashed
box for an artifact (the built image).

## Notation rules

1. Every element shows its name, its type in brackets, its technology and a one-line
   responsibility.
2. Every arrow has a label: a verb phrase and the protocol or tool.
3. Every diagram has a heading that gives its level and scope.
4. A diagram has at most about 15 to 20 elements.
5. Names are the same on every page (see the names list below).
6. Only what the code or config shows appears. Platform behaviour that the code does not call
   directly is not drawn.

## Names used on every page

| Name | C4 type | What it is |
|------|---------|------------|
| Developer | Person | The person who edits code and runs Python in the container |
| Python-Dev Environment | Software system | The whole repository: dev container, workspace and example script |
| Dev Container | Container | Docker image `python-dev`, running as container `Python-Dev` (Debian, Python 3.13) |
| Project Folder | Container (data store) | The repository folder on the host, bind-mounted into the container |
| Docker Engine | External system | Docker Desktop on the developer's computer |
| VS Code with Dev Containers | External system | VS Code and its Dev Containers extension |
| Microsoft Container Registry | External system | Serves the base image `mcr.microsoft.com/devcontainers/python:3.13` |
| Python Package Index | External system | PyPI, which serves `numpy` and `ipykernel` to pip |
| Debian Package Repositories | External system | The apt sources that give `build-essential` and `pkg-config` |
| VS Code Marketplace | External system | Serves the Python, Pylance, debugpy and Jupyter extensions |
| Image Build (Dockerfile) | Component | `.devcontainer/Dockerfile`, the recipe for the image |
| Python Venv | Component | The virtual environment at `/opt/venv` |
| Login PATH Script | Component | `.devcontainer/venv-path.sh`, installed as `/etc/profile.d/zz-venv.sh` |
| VS Code Configuration | Component | `.devcontainer/devcontainer.json` |
| Package List | Component | `requirements.txt` |
| Smoke Test Script | Component | `hello_numpy.py` |

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
`.devcontainer/venv-path.sh`, `requirements.txt`, `hello_numpy.py`, `README.md`
