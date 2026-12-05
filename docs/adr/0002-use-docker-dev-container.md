# ADR-0002: Use a Docker dev container for the Python environment

**Date**: unknown
**Status**: accepted
**Deciders**: repository maintainers
**Backfilled**: yes, reconstructed from the code on 2026-12-05. The original decision date is
unknown.

## Context
The README says that nothing should be installed on the computer except Docker and VS Code.
Python, NumPy, compilers and pip packages must live inside the container. The project must open
in VS Code with one click ([README.md](../../README.md)).

## Decision
We run the Python environment in a Docker container, defined by `.devcontainer/Dockerfile` and
`.devcontainer/devcontainer.json`.

## Alternatives Considered
### Alternative 1: Install Python and NumPy on the host
- **Pros**: No Docker needed. Faster start.
- **Cons**: Host setup differs between users. Packages mix with other projects.
- **Why not**: The README rules this out. Nothing is installed on the host except Docker and VS Code.

### Alternative 2: Use a Python virtual environment on the host only
- **Pros**: Light and simple.
- **Cons**: Still depends on the host Python and build tools.
- **Why not**: (inferred) The repo wants identical setup on every machine.

## Consequences
### Positive
- Same environment for every user, on Apple Silicon and Intel or AMD hosts (README claim).
- Host stays clean.

### Negative
- Docker Desktop must run. The first build is large (README: about 1.9 GB).

### Risks
- Docker or VS Code version changes can break the devcontainer config.
