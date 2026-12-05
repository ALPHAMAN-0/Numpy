---
status: accepted
date: 2026-11-17
decision-makers: project maintainers
---

# Use the Microsoft Python 3.13 devcontainer base image

## Context and Problem Statement

The image needs Python 3.13, a Debian system with a working apt, and a setup that VS Code can use as a dev container. Packages that compile from source also need build tools. Which base image should the Dockerfile start from?

## Decision Drivers

* Python 3.13 is the version named in the README
* VS Code dev containers work with the base image without extra setup
* apt must work, so build tools can be added

## Considered Options

* `mcr.microsoft.com/devcontainers/python:3.13`
* The official `python:3.13` Docker image
* Plain Debian or Ubuntu with Python installed by apt

## Decision Outcome

Chosen option: "`mcr.microsoft.com/devcontainers/python:3.13`", because it is built for dev containers and already has Python 3.13 on Debian. The Dockerfile adds `build-essential` and `pkg-config` with apt.

### Consequences

* Good, because Python 3.13 is ready and VS Code works with the image.
* Bad, because the tag `3.13` is not a full version, so the base image can change under the build.

### Confirmation

`.devcontainer/Dockerfile` starts with `FROM mcr.microsoft.com/devcontainers/python:3.13` and installs the build tools with `apt-get`.

## Pros and Cons of the Options

### Official `python:3.13` Docker image

* Good, because it is widely used and maintained by the Python project.
* Bad, because it is not set up for VS Code dev containers by default (inferred).
* Why not: (inferred) the Microsoft image is built for dev containers.

### Plain Debian or Ubuntu with Python from apt

* Good, because it gives full control.
* Bad, because it needs more setup, and the Python version depends on the distribution.
* Why not: (inferred) it is harder to pin Python 3.13.

## More Information

Backfilled on 2026-12-05 from the code and converted to MADR on 2026-12-06. Evidence: `.devcontainer/Dockerfile`, `README.md`; the Dockerfile was added in commit `6bc5834` (2026-11-17). The original reasoning was not recorded; points marked (inferred) are reconstructed. Risk R-01 in [arc42 §11](../02-arc42/11-risks-and-technical-debt.md) covers the floating tag.
