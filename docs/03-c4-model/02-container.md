# C4 Level 2: Container, Python-Dev Environment

This diagram zooms into the Python-Dev Environment. It shows its two containers, the Dev
Container (which runs Python) and the Project Folder (which stores the code on the host), and
the external systems they use. It is for technical readers.

```mermaid
flowchart TB
    dev(["<b>Developer</b><br/>[Person]"])
    vscode["<b>VS Code with Dev Containers</b><br/>[External System]"]
    docker["<b>Docker Engine</b><br/>[External System]"]
    mcr["<b>Microsoft Container Registry</b><br/>[External System]"]
    pypi["<b>Python Package Index</b><br/>[External System]"]
    apt["<b>Debian Package Repositories</b><br/>[External System]"]
    market["<b>VS Code Marketplace</b><br/>[External System]"]

    subgraph boundary ["Python-Dev Environment [Software System]"]
        devc["<b>Dev Container</b><br/>[Container: Docker image python-dev, Python 3.13 on Debian]<br/>Runs Python 3.13, NumPy and the editor server"]
        folder[("<b>Project Folder</b><br/>[Container: host folder, bind mount]<br/>Holds the code, docs and config")]
    end

    dev -->|"Works in the editor using<br/>[VS Code UI]"| vscode
    vscode -->|"Attaches to and starts tools in<br/>[Dev Containers extension]"| devc
    docker -->|"Runs the container named Python-Dev<br/>[Docker API]"| devc
    devc -->|"Reads and writes files in<br/>[bind mount at /workspaces/Numpy]"| folder
    devc -->|"Pulls base image from<br/>[HTTPS]"| mcr
    devc -->|"Installs numpy and ipykernel from<br/>[pip over HTTPS]"| pypi
    devc -->|"Installs build-essential and pkg-config from<br/>[apt]"| apt
    vscode -->|"Installs extensions from<br/>[HTTPS]"| market

    classDef c4person fill:#08427b,stroke:#052e56,color:#ffffff
    classDef c4container fill:#438dd5,stroke:#2e6295,color:#ffffff
    classDef c4external fill:#999999,stroke:#6b6b6b,color:#ffffff
    class dev c4person
    class devc,folder c4container
    class vscode,docker,mcr,pypi,apt,market c4external
    style boundary fill:none,stroke:#444444,stroke-dasharray:5 5
```

## Elements

| Element | Type | Technology | Responsibility |
|---------|------|------------|----------------|
| Dev Container | Container | Docker image `python-dev`, Debian, Python 3.13 venv at `/opt/venv` | Runs the Python code, the packages and the VS Code server |
| Project Folder | Container (data store) | Host folder, bind mount to `/workspaces/Numpy` | Keeps the code and docs; survives a container rebuild |
| Developer | Person | VS Code or terminal | Uses the environment |
| VS Code with Dev Containers | External system | VS Code, Dev Containers extension | Editor that attaches to the container |
| Docker Engine | External system | Docker Desktop | Builds the image and runs the container |
| Microsoft Container Registry | External system | Container registry | Provides the base image |
| Python Package Index | External system | pip | Provides numpy and ipykernel |
| Debian Package Repositories | External system | apt | Provides build-essential and pkg-config |
| VS Code Marketplace | External system | Extension marketplace | Provides the extensions |

## Relationships

| From | To | Description | Protocol / technology |
|------|----|-------------|-----------------------|
| Developer | VS Code with Dev Containers | Works in the editor | VS Code UI |
| VS Code with Dev Containers | Dev Container | Attaches to the container and starts the extensions | Dev Containers extension |
| Docker Engine | Dev Container | Runs the container named `Python-Dev` | Docker API |
| Dev Container | Project Folder | Reads and writes project files | Bind mount |
| Dev Container | Microsoft Container Registry | Pulls the base image at build time | HTTPS |
| Dev Container | Python Package Index | Installs packages at build time | pip over HTTPS |
| Dev Container | Debian Package Repositories | Installs build tools at build time | apt |
| VS Code with Dev Containers | VS Code Marketplace | Installs the extensions | HTTPS |

The Project Folder is a container in C4 terms because it stores data separately from the
Dev Container. The bind mount is set up by VS Code (`README.md`, the mount is not written in
`devcontainer.json`), and the terminal commands mount it with `-v "$PWD":/workspace`.

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`, `README.md`,
`CLAUDE.md`
