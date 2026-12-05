# C4 Level 1: System Context, Python-Dev Environment

This diagram shows the Python-Dev Environment as one box, the developer who uses it, and the
external systems it depends on when it is built and used. It is for everyone.

```mermaid
flowchart TB
    dev(["<b>Developer</b><br/>[Person]<br/>Edits code and runs Python and NumPy"])
    env["<b>Python-Dev Environment</b><br/>[Software System]<br/>Python 3.13 and NumPy dev container for VS Code or the terminal"]
    vscode["<b>VS Code with Dev Containers</b><br/>[External System]<br/>Editor that opens the folder in the container"]
    docker["<b>Docker Engine</b><br/>[External System]<br/>Docker Desktop, builds and runs the image"]
    mcr["<b>Microsoft Container Registry</b><br/>[External System]<br/>Serves the Python 3.13 base image"]
    pypi["<b>Python Package Index</b><br/>[External System]<br/>Serves numpy and ipykernel"]
    apt["<b>Debian Package Repositories</b><br/>[External System]<br/>Serves build-essential and pkg-config"]
    market["<b>VS Code Marketplace</b><br/>[External System]<br/>Serves the Python and Jupyter extensions"]

    dev -->|"Opens the folder and works in the container using<br/>[VS Code UI]"| vscode
    vscode -->|"Builds and starts the container using<br/>[Docker API]"| docker
    env -->|"Starts from the base image using<br/>[HTTPS]"| mcr
    env -->|"Installs packages from requirements.txt using<br/>[pip over HTTPS]"| pypi
    env -->|"Installs build tools using<br/>[apt over HTTP(S)]"| apt
    env -->|"Installs extensions listed in devcontainer.json using<br/>[HTTPS]"| market

    classDef c4person fill:#08427b,stroke:#052e56,color:#ffffff
    classDef c4system fill:#1168bd,stroke:#0b4884,color:#ffffff
    classDef c4external fill:#999999,stroke:#6b6b6b,color:#ffffff
    class dev c4person
    class env c4system
    class vscode,docker,mcr,pypi,apt,market c4external
```

## Elements

| Element | Type | Technology | Responsibility |
|---------|------|------------|----------------|
| Developer | Person | VS Code or terminal | Edits code, runs scripts, adds packages |
| Python-Dev Environment | Software system | Docker, Python 3.13 | Gives a Python and NumPy setup that needs only Docker and VS Code |
| VS Code with Dev Containers | External system | VS Code, Dev Containers extension | Opens the project in the container and runs the editor tools there |
| Docker Engine | External system | Docker Desktop | Builds the image and runs the container on the host |
| Microsoft Container Registry | External system | Container registry | Provides the base image |
| Python Package Index | External system | pip | Provides the packages in `requirements.txt` |
| Debian Package Repositories | External system | apt | Provides the build tools |
| VS Code Marketplace | External system | VS Code extension marketplace | Provides the extensions the container installs |

## Relationships

| From | To | Description | Protocol / technology |
|------|----|-------------|-----------------------|
| Developer | VS Code with Dev Containers | Opens the folder and works in the container | VS Code UI |
| VS Code with Dev Containers | Docker Engine | Builds the image and starts the container | Docker API |
| Python-Dev Environment | Microsoft Container Registry | Pulls the base image | HTTPS |
| Python-Dev Environment | Python Package Index | Installs packages from `requirements.txt` | pip over HTTPS |
| Python-Dev Environment | Debian Package Repositories | Installs `build-essential` and `pkg-config` | apt |
| Python-Dev Environment | VS Code Marketplace | Installs the extensions in `devcontainer.json` | HTTPS |

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`, `requirements.txt`,
`README.md`
