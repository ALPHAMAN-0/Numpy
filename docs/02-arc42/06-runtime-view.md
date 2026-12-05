# 6. Runtime view

Three scenarios matter most. Each is taken from the README and the config files. No test run
backs them.

## Scenario 1: open the project in VS Code

The developer opens the folder and reopens it in the container. The image is built from
`.devcontainer/Dockerfile` and the container `Python-Dev` starts with the project mounted.

```mermaid
sequenceDiagram
    actor Dev as Developer
    participant VS as VS Code with Dev Containers
    participant Dk as Docker Engine
    participant DC as Dev Container
    Dev->>VS: Reopen in Container
    VS->>Dk: Build image python-dev from .devcontainer/Dockerfile
    Dk-->>VS: Image ready
    VS->>Dk: Start container Python-Dev with the project folder mounted
    Dk->>DC: Start
    VS-->>Dev: Connected, interpreter is /opt/venv/bin/python
```

Notable points:

- The VS Code server and the extensions are installed inside the container
  (`.devcontainer/devcontainer.json`, `customizations.vscode.extensions`).
- The interpreter is set by `python.defaultInterpreterPath` (`.devcontainer/devcontainer.json`).

## Scenario 2: run the smoke test

The developer runs `python hello_numpy.py` in the container terminal. The script prints the NumPy
version, `a + b`, `a @ b` and the mean of `a`.

```mermaid
sequenceDiagram
    actor Dev as Developer
    participant Term as Terminal in Dev Container
    participant Py as Python Venv at /opt/venv
    Dev->>Term: python hello_numpy.py
    Term->>Py: Run hello_numpy.py
    Py-->>Term: Prints NumPy version, a + b, a @ b, mean of a
    Term-->>Dev: Output shown
```

Notable points:

- `python` resolves to `/opt/venv/bin/python` only if the PATH rule holds in the terminal
  (see [ADR-0005](../04-adr/0005-venv-at-opt-venv-first-on-path.md) and NFR-01 in the
  [RTM](../05-rtm/README.md#non-functional-requirements)).
- The script has no error handling (`hello_numpy.py`, see R-07 in [§11](11-risks-and-technical-debt.md)).

## Scenario 3: run without VS Code

The developer builds the image and runs a shell or one script in it from the terminal.

```mermaid
sequenceDiagram
    actor Dev as Developer
    participant CLI as Shell on the host
    participant Dk as Docker Engine
    participant DC as Dev Container
    Dev->>CLI: docker build -f .devcontainer/Dockerfile -t python-dev .
    CLI->>Dk: Build image python-dev
    Dev->>CLI: docker run --rm -v "$PWD":/workspace -w /workspace python-dev bash
    CLI->>Dk: Start one-off container
    Dk->>DC: Start
    Dk-->>Dev: Interactive shell, or script output
```

Notable points:

- `--rm` deletes the container on exit, so `pip install`s made there are temporary (`README.md`).

**Evidence:** `README.md`, `.devcontainer/devcontainer.json`, `.devcontainer/Dockerfile`,
`hello_numpy.py`
