# Python-Dev

A ready-to-use **Python 3.13 + NumPy** development environment that runs in Docker
and opens directly in **VS Code**. Nothing is installed on your computer except Docker
and VS Code. Python, NumPy, compilers and everything you `pip install` live inside the
container, and your code stays in this folder on your machine.

| | |
|---|---|
| Base image | [`mcr.microsoft.com/devcontainers/python:3.13`](https://mcr.microsoft.com/en-us/artifact/mar/devcontainers/python) (Debian) |
| Python | 3.13, in a virtual environment at `/opt/venv` |
| Preinstalled | `numpy`, `ipykernel` for Jupyter notebooks (from [`requirements.txt`](requirements.txt)) |
| Build tools | `build-essential`, `pkg-config` (so packages that compile from source install fine) |
| VS Code extensions | Python, Pylance, Python Debugger, Jupyter (installed inside the container automatically) |
| Container name | `Python-Dev` |
| Image name (terminal use) | `python-dev` |

---

## Contents

- [Requirements](#requirements)
- [Quick start (VS Code)](#quick-start-vs-code)
- [Writing and running code](#writing-and-running-code)
- [Installing packages](#installing-packages)
- [Using it from a terminal (without VS Code)](#using-it-from-a-terminal-without-vs-code)
- [Project layout](#project-layout)
- [How it works](#how-it-works)
- [Everyday commands](#everyday-commands)
- [Troubleshooting](#troubleshooting)

---

## Requirements

1. **Docker Desktop**: <https://www.docker.com/products/docker-desktop/>. It must be
   **running** (whale icon in the menu bar) whenever you use the environment.
2. **VS Code**: <https://code.visualstudio.com/>
3. The VS Code extension **Dev Containers** (`ms-vscode-remote.remote-containers`).
   Install it from the Extensions view, or run:
   ```bash
   code --install-extension ms-vscode-remote.remote-containers
   ```

Works on Apple Silicon (arm64) and Intel/AMD (x86_64) machines. Docker pulls the
right image automatically.

---

## Quick start (VS Code)

```bash
git clone https://github.com/ALPHAMAN-0/Numpy.git
code Numpy
```

1. VS Code shows a popup: **"Folder contains a Dev Container configuration file."**
   Click **Reopen in Container**.
   If you miss the popup, press `Cmd+Shift+P` (macOS) / `Ctrl+Shift+P` (Windows/Linux)
   and run **Dev Containers: Reopen in Container**.
2. The first start builds the image. This takes a few minutes and downloads about 1.9 GB.
   Later starts take a few seconds.
3. You are connected when the bottom-left corner of VS Code shows
   **`Dev Container: Python-Dev`**.
4. Open the terminal (`` Ctrl+` ``) and check it:
   ```bash
   python hello_numpy.py
   ```
   Expected output:
   ```text
   NumPy version: 2.x.x
   a + b =
    [[1 3]
    [5 7]]
   a @ b =
    [[ 4  7]
    [ 8 15]]
   mean of a: 2.5
   ```

---

## Writing and running code

All files you create in VS Code are saved in this folder on your computer (inside the
container the folder is mounted at `/workspaces/Numpy`). Closing VS Code or deleting the
container never deletes your code.

| What | How |
|---|---|
| Run a script | Open a `.py` file and click **▶ Run Python File** (top right), or in the terminal: `python my_script.py` |
| Debug | Set a breakpoint (click left of a line number), then press `F5` and choose **Python Debugger: Current File** |
| Jupyter notebook | Create a file ending in `.ipynb`, click **Select Kernel** → **Python Environments** → `/opt/venv/bin/python`, and run cells with `Shift+Enter` |
| Interactive Python | Type `python` in the terminal (`exit()` to leave) |

The Python interpreter is already selected for you (`/opt/venv/bin/python`). If VS Code
ever asks, choose that one.

---

## Installing packages

Open the terminal **inside VS Code** (it is already inside the container) and use pip as
usual. No `sudo` needed:

```bash
pip install pandas matplotlib scikit-learn
```

**Keeping packages after a rebuild:**

| Action | Packages installed with `pip install` |
|---|---|
| Close / reopen VS Code | ✅ kept |
| Restart Docker or your computer | ✅ kept |
| **Rebuild Container** | ❌ removed |

To make a package permanent, add it to [`requirements.txt`](requirements.txt), one per line:

```text
numpy
pandas
matplotlib
```

Then run **Dev Containers: Rebuild Container** (`Cmd/Ctrl+Shift+P`). Packages in
`requirements.txt` are installed into the image itself, so they are always there.

Tip: `pip freeze > requirements.txt` saves the exact versions of everything currently
installed.

**System (apt) packages**: if a library needs a system package, install it with
`sudo apt-get update && sudo apt-get install -y <package>`. To keep it permanently, add it
to the `apt-get install` line in [`.devcontainer/Dockerfile`](.devcontainer/Dockerfile) and
rebuild.

---

## Using it from a terminal (without VS Code)

Run these from the **project folder**. If you run them from somewhere else, Docker mounts
that folder instead of the project.

```bash
cd path/to/Numpy

# 1. Build the image (first time, or after changing the Dockerfile / requirements.txt)
docker build -f .devcontainer/Dockerfile -t python-dev .

# 2. Open a shell inside it, with this folder mounted at /workspace
docker run -it --rm -v "$PWD":/workspace -w /workspace python-dev bash

# Or run one script and exit
docker run --rm -v "$PWD":/workspace -w /workspace python-dev python hello_numpy.py
```

`--rm` deletes the container when you exit, so `pip install`s made there are temporary.
Put permanent packages in `requirements.txt` and rebuild.

---

## Project layout

```text
Numpy/
├── .devcontainer/
│   ├── devcontainer.json   # VS Code: container name, extensions, Python interpreter, PATH
│   ├── Dockerfile          # Image: Python 3.13, build tools, /opt/venv, requirements
│   └── venv-path.sh        # Keeps /opt/venv first on PATH in login shells
├── requirements.txt        # Python packages baked into the image (edit me)
├── hello_numpy.py          # Example script to check that everything works
├── README.md               # This guide
├── ARCHITECTURE.md         # Short technical overview
├── DevContainer.md         # Component note: the dev container
├── Repo_Root.md            # Component note: the workspace
├── CLAUDE.md               # Notes for AI coding assistants
└── Instruction.md          # Prompt used to generate the architecture notes
```

---

## How it works

```mermaid
flowchart LR
    subgraph Host["Your computer"]
        VSCode["VS Code<br/>(Dev Containers extension)"]
        Folder["Project folder<br/>Numpy/"]
    end
    subgraph Docker["Docker: container Python-Dev"]
        Server["VS Code Server<br/>+ Python / Jupyter extensions"]
        Venv["/opt/venv<br/>Python 3.13 + NumPy"]
        Mount["/workspaces/Numpy"]
    end
    VSCode -- "connects to" --> Server
    Server -- "runs code with" --> Venv
    Folder <-- "bind mount (live sync)" --> Mount
    Venv -- "reads / writes" --> Mount
```

1. **Reopen in Container** makes VS Code build an image from
   [`.devcontainer/Dockerfile`](.devcontainer/Dockerfile) and start a container named
   `Python-Dev`.
2. The Dockerfile creates a Python virtual environment at `/opt/venv` owned by the
   `vscode` user and installs `requirements.txt` into it. That is why `pip install`
   works without `sudo`.
3. The venv is kept **first on `PATH`** everywhere, so `python` and `pip` always mean the
   venv and never the image's system Python (which has no project packages):
   - `ENV PATH` in the Dockerfile covers plain shells and `docker run`.
   - [`.devcontainer/venv-path.sh`](.devcontainer/venv-path.sh), installed as
     `/etc/profile.d/zz-venv.sh`, covers login shells. The base image's own profile script
     moves `/usr/local/bin` to the front, and this one runs after it.
   - `remoteEnv.PATH` in `devcontainer.json` covers VS Code's terminals and extensions.
4. Your project folder is mounted into the container, so edits on either side are the
   same file.
5. VS Code installs a small server plus the Python extensions **inside** the container.
   IntelliSense, running, debugging and notebooks all use the container's Python.

---

## Everyday commands

| Task | How |
|---|---|
| Start working | Open the folder in VS Code → **Reopen in Container** (or File → Open Recent) |
| Leave the container | `Cmd/Ctrl+Shift+P` → **Dev Containers: Reopen Folder Locally** |
| Apply changes to `Dockerfile` / `requirements.txt` | `Cmd/Ctrl+Shift+P` → **Dev Containers: Rebuild Container** |
| See the container | `docker ps --filter name=Python-Dev` |
| Stop the container | `docker stop Python-Dev` |
| Remove it (code is safe) | `docker rm -f Python-Dev` |
| Free disk space | `docker image prune` (removes unused images; the next start rebuilds) |

---

## Troubleshooting

<details>
<summary><b><code>Cannot connect to the Docker daemon</code> / <code>failed to connect to the docker API</code></b></summary>

Docker Desktop is not running. Start it (macOS: `open -a Docker`), wait until the whale
icon stops animating, then try again.
</details>

<details>
<summary><b><code>Unable to find image 'python-dev:latest' locally</code> … <code>pull access denied</code></b></summary>

The image does not exist on your machine yet (or Docker's data was reset), so Docker
tried to download it from Docker Hub, where it doesn't exist. Build it first, from the
project folder:

```bash
docker build -f .devcontainer/Dockerfile -t python-dev .
```

VS Code does not need this step. It builds its own image when you **Reopen in
Container**.
</details>

<details>
<summary><b><code>ModuleNotFoundError: No module named 'numpy'</code></b></summary>

- Make sure you are **inside** the container: bottom-left must say
  `Dev Container: Python-Dev`.
- Check the interpreter: `Cmd/Ctrl+Shift+P` → **Python: Select Interpreter** →
  `/opt/venv/bin/python`.
- In the terminal, `which python` should print `/opt/venv/bin/python`. If not, run
  **Dev Containers: Rebuild Container**.
</details>

<details>
<summary><b><code>The container name "/Python-Dev" is already in use</code></b></summary>

An old container with the same name exists (for example from opening the folder through a
different path). Remove it and reopen:

```bash
docker rm -f Python-Dev
```
</details>

<details>
<summary><b>A package fails to install with a compiler / "wheel" error</b></summary>

Most packages install from prebuilt wheels. If one needs a system library, install it with
apt (see [System (apt) packages](#installing-packages)), then `pip install` again.
</details>

<details>
<summary><b>The first build is slow or runs out of disk space</b></summary>

The image is about 1.9 GB. Check free space in Docker Desktop → Settings → Resources,
and run `docker system df` to see usage.
</details>
