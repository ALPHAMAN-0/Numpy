# 2. Architecture constraints

These are the limits the design must respect. Each one names its source.

## Technical constraints

| Constraint | Background / evidence |
|------------|-----------------------|
| Docker must be running on the host | `README.md` ("Docker Desktop, running") |
| Base image is `mcr.microsoft.com/devcontainers/python:3.13` (Debian) | `.devcontainer/Dockerfile` (`FROM`) |
| Python 3.13 is the interpreter version | `.devcontainer/Dockerfile`, `README.md` |
| Editor integration uses the VS Code Dev Containers extension | `.devcontainer/devcontainer.json`, `README.md` |
| Packages must install without sudo, so the venv is owned by the `vscode` user | `.devcontainer/Dockerfile` (`chown -R vscode:vscode /opt/venv`) |
| Build tools `build-essential` and `pkg-config` come from apt | `.devcontainer/Dockerfile` |

## Organisational constraints

Not applicable: none stated in the repository. The repository has no team process, release
schedule or CI configuration (`.github/workflows/` is not in the repository).

## Conventions

- The Docker image name is lowercase `python-dev`. The container name is `Python-Dev`
  (`CLAUDE.md`, `.devcontainer/devcontainer.json`).
- Permanent packages go in `requirements.txt`, one per line, without version pins
  (`requirements.txt`, `README.md`).
- `/opt/venv/bin` must stay first on PATH in three places (see
  [ADR-0005](../04-adr/0005-venv-at-opt-venv-first-on-path.md)).
- Commit subjects use the `feat:`, `fix:` and `docs:` prefixes (observed in `git log`).
- Git history before commit `847de51` contains files that were removed as malicious. Do not
  restore them (`CLAUDE.md`, see R-03 in [§11](11-risks-and-technical-debt.md)).

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`, `requirements.txt`,
`CLAUDE.md`, `README.md`
