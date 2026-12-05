---
status: accepted
date: 2026-11-17
decision-makers: project maintainers
---

# Use a Docker dev container for the Python environment

## Context and Problem Statement

Python, NumPy, compilers and pip packages must work the same way on every machine, and the host should stay clean. The project must open in VS Code in one step. How should the Python environment be provided?

## Decision Drivers

* Nothing is installed on the host except Docker and VS Code (README)
* One setup for every user, on Apple Silicon and on Intel or AMD hosts (README)
* The project opens with **Reopen in Container** (`.devcontainer/devcontainer.json`)

## Considered Options

* Docker dev container, built from `.devcontainer/Dockerfile`
* Python and NumPy installed on the host
* A Python virtual environment on the host only

## Decision Outcome

Chosen option: "Docker dev container", because it is the only option that meets the README rule that nothing is installed on the host except Docker and VS Code, and it gives every user the same image.

### Consequences

* Good, because the same environment runs for every user (README claim).
* Good, because the host stays clean.
* Bad, because Docker Desktop must be running, and the first build is large (README: about 1.9 GB).

### Confirmation

`.devcontainer/devcontainer.json` names `Dockerfile` as its build file, and the README gives the terminal commands `docker build` and `docker run`. A change that installs Python or packages on the host would break the README rule.

## Pros and Cons of the Options

### Python and NumPy installed on the host

* Good, because no Docker is needed and the start is faster.
* Bad, because the host setup differs between users.
* Bad, because packages mix with those of other projects.
* Why not: the README rules this out.

### A Python virtual environment on the host only

* Good, because it is light and simple.
* Bad, because it still depends on the host Python and build tools (inferred).
* Why not: (inferred) it does not give the same setup on every machine.

## More Information

Backfilled on 2026-12-05 from the code and converted to MADR on 2026-12-06. Evidence: `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`, `README.md`; the files were added in commit `6bc5834` (2026-11-17). The original reasoning was not recorded; points marked (inferred) are reconstructed.
