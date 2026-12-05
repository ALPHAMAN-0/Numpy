# 5. Building block view

The building blocks are the files that make up the environment. The diagrams are in the
[C4 model](../03-c4-model/README.md).

## Level 1: whole system

Whitebox of the whole system. See [C4 Level 2: Container](../03-c4-model/02-container.md).

| Building block | Responsibility | Source path |
|----------------|----------------|-------------|
| Dev Container | Builds and runs the Python-Dev container, with the VS Code settings | `.devcontainer/` |
| Package list | Names the Python packages baked into the image | `requirements.txt` |
| Smoke test script | Prints the NumPy version and simple array results | `hello_numpy.py` |
| Project Folder | The repository on the host, bind-mounted into the container | the repository root |
| Documentation | User guide, architecture notes, component notes | `README.md`, `ARCHITECTURE.md`, `DevContainer.md`, `Repo_Root.md`, `docs/` |

## Level 2: Dev Container

Inside the Dev Container, see [C4 Level 3: Component](../03-c4-model/03-component.md).

| Building block | Responsibility | Source path |
|----------------|----------------|-------------|
| Image build | Installs build tools with apt, creates the venv, copies the profile script, installs packages | `.devcontainer/Dockerfile` |
| VS Code configuration | Container name, build file, extensions, interpreter path, `remoteEnv.PATH` | `.devcontainer/devcontainer.json` |
| Login PATH script | Moves `/opt/venv/bin` back to the front of PATH in login shells | `.devcontainer/venv-path.sh` |

## Important interfaces

- The Dockerfile reads `requirements.txt` at build time (`COPY`, then `pip install -r`).
- The Dockerfile copies `venv-path.sh` to `/etc/profile.d/zz-venv.sh`. The script must sort after
  the base image's `00-restore-env.sh` (`CLAUDE.md`).
- `devcontainer.json` names the Dockerfile as its build file, and the Dockerfile is built with
  the repository root as its context (`"context": ".."`).

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
`.devcontainer/venv-path.sh`, `requirements.txt`, `hello_numpy.py`, `CLAUDE.md`
