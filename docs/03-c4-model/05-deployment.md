# C4 Deployment: Developer computer

There is no production hosting. The "deployment" is the image built on the developer's computer
and the container that runs from it. This diagram shows where each part runs. It is for
developers and operators.

```mermaid
flowchart TB
    subgraph host ["Developer computer [Deployment node: Docker Desktop host]"]
        folder[("<b>Project Folder</b><br/>[Container: host folder]<br/>Code, docs and config")]
        image["<b>python-dev image</b><br/>[Artifact: built from .devcontainer/Dockerfile]<br/>Python 3.13 venv and NumPy"]
        subgraph ctr ["Python-Dev container [Deployment node: Docker container]"]
            devc["<b>Dev Container</b><br/>[Container: Python 3.13 on Debian]<br/>Runs the code and the VS Code server"]
        end
    end
    mcr["<b>Microsoft Container Registry</b><br/>[External System]<br/>Base image"]

    mcr -->|"Provides the base image for<br/>[docker build]"| image
    image -->|"Starts as<br/>[docker run or Reopen in Container]"| devc
    devc -->|"Reads and writes files through<br/>[bind mount]"| folder

    classDef c4container fill:#438dd5,stroke:#2e6295,color:#ffffff
    classDef c4external fill:#999999,stroke:#6b6b6b,color:#ffffff
    classDef c4artifact fill:#ffffff,stroke:#438dd5,color:#000000,stroke-dasharray:3 3
    class folder,devc c4container
    class mcr c4external
    class image c4artifact
    style host fill:none,stroke:#444444
    style ctr fill:none,stroke:#444444
```

Legend for this diagram: the dashed box is the built image (an artifact). The other boxes follow
the [legend in the C4 README](README.md#legend).

## Elements

| Element | Type | Where it runs | Source |
|---------|------|---------------|--------|
| python-dev image | Artifact | Docker Desktop on the developer computer | `.devcontainer/Dockerfile`, built with `docker build -f .devcontainer/Dockerfile -t python-dev .` |
| Python-Dev container | Deployment node | Docker Desktop | `runArgs` in `.devcontainer/devcontainer.json` (`--name Python-Dev`) |
| Dev Container | Container | Inside the Python-Dev container | `.devcontainer/Dockerfile` |
| Project Folder | Data store | Developer's disk, mounted into the container | `README.md` |
| Microsoft Container Registry | External system | Remote | `.devcontainer/Dockerfile` (`FROM`) |

## Build and run (as documented)

| Step | Command or action | Config file |
|------|-------------------|-------------|
| Build and start (VS Code) | Dev Containers: Reopen in Container | `.devcontainer/devcontainer.json` |
| Build (terminal) | `docker build -f .devcontainer/Dockerfile -t python-dev .` | `.devcontainer/Dockerfile` |
| Run (terminal) | `docker run -it --rm -v "$PWD":/workspace -w /workspace python-dev bash` | none |
| Rebuild after changes | Dev Containers: Rebuild Container | `requirements.txt`, `.devcontainer/Dockerfile` |

The production hosting is not applicable: the repository contains no deployment to a server.

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`, `README.md`
