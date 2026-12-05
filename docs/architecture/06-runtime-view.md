# 6. Runtime view

Three scenarios. They follow the README and the config files. No test run backs them.

## Scenario 1: open the project in VS Code

```mermaid
sequenceDiagram
    actor Dev as Developer
    participant VS as VS Code
    participant Dk as Docker
    Dev->>VS: Reopen in Container
    VS->>Dk: Build image from .devcontainer/Dockerfile
    Dk-->>VS: Image python-dev ready
    VS->>Dk: Start container Python-Dev with project mounted
    VS-->>Dev: Connected, interpreter is /opt/venv/bin/python
```

## Scenario 2: run the smoke test

```mermaid
sequenceDiagram
    actor Dev as Developer
    participant Term as Terminal in container
    participant Py as Python in /opt/venv
    Dev->>Term: python hello_numpy.py
    Term->>Py: Run script
    Py-->>Term: Print NumPy version, a + b, a @ b, mean of a
    Term-->>Dev: Output shown
```

## Scenario 3: run without VS Code

```mermaid
sequenceDiagram
    actor Dev as Developer
    participant CLI as Shell on host
    participant Dk as Docker
    Dev->>CLI: docker build -f .devcontainer/Dockerfile -t python-dev .
    CLI->>Dk: Build image
    Dev->>CLI: docker run --rm with project folder mounted
    CLI->>Dk: Start one-off container
    Dk-->>Dev: Interactive shell, or script output
```
