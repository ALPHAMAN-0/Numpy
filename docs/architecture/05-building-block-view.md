# 5. Building block view

## Level 1: whole system

```mermaid
flowchart TD
    DC["devcontainer config"]
    Req["requirements.txt"]
    Script["hello_numpy.py"]
    Docs["Root notes and docs"]
    DC -- "installs packages from" --> Req
    DC -- "mounts workspace with" --> Script
    Script -- "imports numpy from" --> Req
    Docs -- "describe" --> DC
```

| Block | Responsibility | Source path |
|-------|----------------|-------------|
| Devcontainer config | Builds and starts the Python-Dev container, sets the VS Code settings | `.devcontainer/` |
| Package list | Names the Python packages baked into the image | `requirements.txt` |
| Example script | Smoke test that prints NumPy version and simple array results | `hello_numpy.py` |
| Root notes | User guide, architecture notes, component notes | `README.md`, `ARCHITECTURE.md`, `DevContainer.md`, `Repo_Root.md` |

## Level 2: devcontainer folder

```mermaid
flowchart TD
    Dockerfile["Dockerfile"]
    JSON["devcontainer.json"]
    Profile["venv-path.sh"]
    JSON -- "builds from" --> Dockerfile
    Dockerfile -- "copies into profile.d" --> Profile
```

| Block | Responsibility | Source path |
|-------|----------------|-------------|
| Dockerfile | Installs build tools, creates the venv, installs requirements | `.devcontainer/Dockerfile` |
| devcontainer.json | Container name, extensions, interpreter path, remoteEnv PATH | `.devcontainer/devcontainer.json` |
| venv-path.sh | Moves /opt/venv back to the front of PATH in login shells | `.devcontainer/venv-path.sh` |
