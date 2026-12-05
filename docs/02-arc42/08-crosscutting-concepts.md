# 8. Crosscutting concepts

The concepts below apply across the building blocks. Concepts the repository does not have
(login, sessions, input validation, logging, error handling in the app code) are not listed,
because the only script has none of them.

## Container user and permissions

The container runs as the non-root user `vscode` (`.devcontainer/devcontainer.json`,
`remoteUser`). The venv at `/opt/venv` is owned by `vscode`, so `pip install` works without sudo
(`.devcontainer/Dockerfile`, `chown -R vscode:vscode /opt/venv`).

## Python environment rule

The venv at `/opt/venv` must be first on PATH in plain shells, login shells and VS Code
terminals. Otherwise the terminal uses the system Python, which has no NumPy. The rule is set in
three places (`.devcontainer/Dockerfile`, `.devcontainer/venv-path.sh`,
`.devcontainer/devcontainer.json`). Details are in [ADR-0005](../04-adr/0005-venv-at-opt-venv-first-on-path.md).

## Package management

Packages are listed in `requirements.txt`, one per line, with no version pins. The Dockerfile
copies the file into the image and runs `pip install --no-cache-dir -r` on it. Packages that a
user installs by hand in the terminal are kept until the container is rebuilt, and are lost on
rebuild (`README.md`).

## Build tools

`build-essential` and `pkg-config` are installed with apt, so that packages which compile from
source can install (`.devcontainer/Dockerfile`).

## Persistence

The project files live on the host through a bind mount, so they survive a rebuild or removal of
the container (`README.md`). The container itself and its pip installs do not survive a
rebuild.

## Configuration

Configuration is in environment variables (`PATH`, `VIRTUAL_ENV`) set by the image, and in the
VS Code settings in `.devcontainer/devcontainer.json`. There is no application configuration
file.

## Secrets

No secrets are used, and no credential file is tracked in the repository. The configuration
names no secret, and the build needs no credentials.

## Ignored files

Python caches (`__pycache__/`, `*.pyc`), `.venv/`, `.ipynb_checkpoints/` and `node_modules` are
listed in `.gitignore`.

## Testing approach

Not applicable: the repository has no test suite and no linter (`CLAUDE.md`). See R-02 in
[§11](11-risks-and-technical-debt.md).

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
`.devcontainer/venv-path.sh`, `requirements.txt`, `.gitignore`, `README.md`, `CLAUDE.md`
