# 7. Deployment view

There is no production hosting. The "deployment" is the image built on the developer's computer,
and the container that runs from it. The diagram is in the
[C4 deployment page](../03-c4-model/05-deployment.md).

## Infrastructure

| Item | Where it runs | Source |
|------|---------------|--------|
| python-dev image | Docker Desktop on the developer's computer | `.devcontainer/Dockerfile` |
| Python-Dev container | Docker Desktop, started by VS Code or `docker run` | `.devcontainer/devcontainer.json` (`runArgs`) |
| Base image | Pulled from the Microsoft Container Registry at build time | `.devcontainer/Dockerfile` (`FROM`) |
| Project folder | The developer's disk, bind-mounted into the container | `README.md` |

## Environments

Only the local environment exists. The repository has no preview or production environment.

## Build and run

| Step | Command or action | Config file |
|------|-------------------|-------------|
| Build and start (VS Code) | Dev Containers: Reopen in Container | `.devcontainer/devcontainer.json` |
| Build (terminal) | `docker build -f .devcontainer/Dockerfile -t python-dev .` | `.devcontainer/Dockerfile` |
| Run (terminal) | `docker run -it --rm -v "$PWD":/workspace -w /workspace python-dev bash` | none |
| Rebuild after changes | Dev Containers: Rebuild Container | `requirements.txt`, `.devcontainer/Dockerfile` |

The README states that the first build downloads about 1.9 GB. This is a documented estimate, not
a measured value.

## Configuration

| Environment variable | Purpose | Required |
|----------------------|---------|----------|
| `VIRTUAL_ENV` | Points at the venv at `/opt/venv` (set in `.devcontainer/Dockerfile`) | No: set by the image |
| `PATH` | Puts `/opt/venv/bin` first (set in `.devcontainer/Dockerfile` and `remoteEnv.PATH`) | No: set by the image |
| `containerEnv:PATH` | Read by `remoteEnv.PATH` in `.devcontainer/devcontainer.json` | No: set by the image |

The `python.defaultInterpreterPath` VS Code setting selects `/opt/venv/bin/python`
(`.devcontainer/devcontainer.json`). It is a setting, not an environment variable. The
repository needs no secret values and no credentials to build.

**Evidence:** `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`, `README.md`,
`CLAUDE.md`
