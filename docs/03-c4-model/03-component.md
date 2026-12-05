# C4 Level 3: Component, Dev Container

This diagram zooms into the Dev Container. It shows the files that build and configure it,
the venv they produce, and the script that runs in it. The repository has one container with
internal structure, so there is one section. It is for developers.

## Dev Container

```mermaid
flowchart TB
    vscode["<b>VS Code with Dev Containers</b><br/>[External System]"]
    docker["<b>Docker Engine</b><br/>[External System]"]
    pypi["<b>Python Package Index</b><br/>[External System]"]
    folder[("<b>Project Folder</b><br/>[Container: host folder, bind mount]")]

    subgraph devBoundary ["Dev Container [Container: Docker image python-dev]"]
        build["<b>Image Build (Dockerfile)</b><br/>[Component: Dockerfile]<br/>Installs build tools, creates the venv, bakes packages"]
        cfg["<b>VS Code Configuration</b><br/>[Component: devcontainer.json]<br/>Container name, extensions, interpreter, remote PATH"]
        venv["<b>Python Venv</b><br/>[Component: Python 3.13 venv at /opt/venv]<br/>Runs Python with numpy and ipykernel"]
        path["<b>Login PATH Script</b><br/>[Component: shell profile script]<br/>Keeps /opt/venv/bin first in login shells"]
        reqs["<b>Package List</b><br/>[Component: requirements.txt]<br/>Names the packages baked into the image"]
        smoke["<b>Smoke Test Script</b><br/>[Component: Python script]<br/>Prints NumPy version and array results"]
    end

    cfg -->|"Builds the image from<br/>[Dockerfile path]"| build
    build -->|"Creates and fills<br/>[pip install -r]"| venv
    reqs -->|"Lists packages for<br/>[COPY into build]"| build
    build -->|"Copies the profile script into<br/>[/etc/profile.d]"| path
    path -->|"Puts venv first on PATH for<br/>[login shells]"| venv
    smoke -->|"Runs with<br/>[python]"| venv
    docker -->|"Builds from<br/>[Docker API]"| build
    vscode -->|"Reads settings from<br/>[devcontainer.json]"| cfg
    build -->|"Installs numpy and ipykernel from<br/>[pip over HTTPS]"| pypi
    folder -->|"Provides the workspace with<br/>[bind mount]"| smoke

    classDef c4container fill:#438dd5,stroke:#2e6295,color:#ffffff
    classDef c4component fill:#85bbf0,stroke:#5d82a8,color:#000000
    classDef c4external fill:#999999,stroke:#6b6b6b,color:#ffffff
    class folder c4container
    class build,cfg,venv,path,reqs,smoke c4component
    class vscode,docker,pypi c4external
    style devBoundary fill:none,stroke:#444444,stroke-dasharray:5 5
```

## Elements

| Element | Type | Source path | Responsibility |
|---------|------|-------------|----------------|
| Image Build (Dockerfile) | Component | `.devcontainer/Dockerfile` | Starts from the base image, installs build tools with apt, creates `/opt/venv` owned by `vscode`, copies the profile script, installs `requirements.txt` |
| VS Code Configuration | Component | `.devcontainer/devcontainer.json` | Sets the container name `Python-Dev`, the build file, extensions, the interpreter path and `remoteEnv.PATH` |
| Python Venv | Component | `/opt/venv` (created by the Dockerfile) | The Python 3.13 environment that runs the code |
| Login PATH Script | Component | `.devcontainer/venv-path.sh` | Moves `/opt/venv/bin` back to the front of PATH in login shells |
| Package List | Component | `requirements.txt` | Two packages: `numpy` and `ipykernel` |
| Smoke Test Script | Component | `hello_numpy.py` | Prints the NumPy version, `a + b`, `a @ b` and the mean of `a` |

## Relationships

| From | To | Description | Protocol / technology |
|------|----|-------------|-----------------------|
| VS Code Configuration | Image Build (Dockerfile) | Names the Dockerfile as the build file | devcontainer.json |
| Image Build (Dockerfile) | Python Venv | Creates the venv and installs packages into it | pip |
| Package List | Image Build (Dockerfile) | Copied into the image during the build | COPY |
| Image Build (Dockerfile) | Login PATH Script | Copies the script to `/etc/profile.d/zz-venv.sh` | COPY |
| Login PATH Script | Python Venv | Puts the venv first on PATH | shell |
| Smoke Test Script | Python Venv | Runs under the venv's Python | python |
| Image Build (Dockerfile) | Python Package Index | Installs numpy and ipykernel | pip over HTTPS |

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
`.devcontainer/venv-path.sh`, `requirements.txt`, `hello_numpy.py`
