# Numpy (Python-Dev)

## Commands
- Build image: `docker build -f .devcontainer/Dockerfile -t python-dev .`
- Shell in container: `docker run -it --rm -v "$PWD":/workspace -w /workspace python-dev bash`
- Smoke test: `python hello_numpy.py` (inside the container)
- No test suite or linter configured.

## Rules
- Docker image name must be lowercase (`python-dev`); the container name is `Python-Dev`.
- Permanent Python packages go in `requirements.txt`, not ad-hoc `pip install` (lost on rebuild).
- Keep `/opt/venv/bin` first on `PATH` in all three places: `ENV PATH`, `.devcontainer/venv-path.sh` (→ `/etc/profile.d/zz-venv.sh`, must sort after the base image's `00-restore-env.sh`), and `remoteEnv.PATH`. Otherwise VS Code terminals get system Python without numpy.
- `pip` runs as the `vscode` user into `/opt/venv`; don't install into system Python.
- Git history before `847de51` contains removed malware (`.vscode/tasks.json`, `public/fonts/*`); never restore files from those commits.

## Read first
- `.devcontainer/Dockerfile`
- `.devcontainer/devcontainer.json`
- `README.md`

Architecture: see ARCHITECTURE.md — read before structural changes
