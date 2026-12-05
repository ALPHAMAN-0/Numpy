# ADR-0003: Use the Microsoft Python 3.13 devcontainer base image

**Date**: unknown
**Status**: accepted
**Deciders**: repository maintainers
**Backfilled**: yes, reconstructed from the code on 2026-12-05. The original decision date is
unknown.

## Context
The image must have Python 3.13 and a Debian system with a working apt. Packages that compile
from source need build tools ([.devcontainer/Dockerfile](../../.devcontainer/Dockerfile)). The
README names Python 3.13 as the version.

## Decision
We start from the image mcr.microsoft.com/devcontainers/python:3.13 and add build-essential and
pkg-config with apt.

## Alternatives Considered
### Alternative 1: Official python:3.13 Docker image
- **Pros**: Widely used. Maintained by the Python project.
- **Cons**: Not set up for VS Code dev containers by default.
- **Why not**: (inferred) The repo uses the Microsoft image, which is built for dev containers.

### Alternative 2: Plain Debian or Ubuntu with Python installed by apt
- **Pros**: Full control.
- **Cons**: More setup. Python version depends on the distribution.
- **Why not**: (inferred) Harder to pin Python 3.13 exactly.

## Consequences
### Positive
- Python 3.13 is ready. VS Code works with the image without extra setup.

### Negative
- The tag `3.13` is not a full version. The base image can change.

### Risks
- A base image update changes the Python patch version. See risk R-01 in
  [section 11](../architecture/11-risks-and-technical-debt.md).
