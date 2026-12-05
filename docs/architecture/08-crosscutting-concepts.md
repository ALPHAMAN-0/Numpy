# 8. Crosscutting concepts

| Concept | What the repository does | Source |
|---------|--------------------------|--------|
| Authentication and authorisation | Not applicable: no users, login or services in the repo. The container runs as the non-root user `vscode`. | `.devcontainer/devcontainer.json` |
| Secrets | None used. No credential files are tracked. Name-only config. | `.gitignore` |
| Configuration | Environment variables PATH and VIRTUAL_ENV, plus the VS Code interpreter setting. No app config file. | `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json` |
| Package management | pip, versions not pinned, packages listed one per line. | `requirements.txt` |
| Build tools | build-essential and pkg-config installed with apt, so packages can compile. | `.devcontainer/Dockerfile` |
| Persistence | Project files live on the host through a bind mount. The container and its pip installs are not kept after a rebuild. | `README.md` |
| Error handling | Not applicable: the only script has no error handling and no logic beyond printing. | `hello_numpy.py` |
| Validation | Not applicable: the repo accepts no input. | none |
| Logging | Not applicable: the script uses print only. | `hello_numpy.py` |
| Internationalisation | Not applicable: the output is English text in one script. | `hello_numpy.py` |
| Ignored files | Python caches, virtual envs and notebook checkpoints are ignored by git. | `.gitignore` |

## Python environment rule

The venv at /opt/venv must be first on PATH in plain shells, login shells and VS Code
terminals. Otherwise the terminal uses the system Python, which has no NumPy. Details are in
[ADR-0005](../adr/0005-venv-at-opt-venv-first-on-path.md).
