---
status: accepted
date: 2026-11-17
decision-makers: project maintainers
---

# Bake project packages into the image at build time

## Context and Problem Statement

The project needs NumPy and ipykernel from the first start. Packages that users install by hand in the terminal are lost when the container is rebuilt. How should the project's Python packages get into the environment?

## Decision Drivers

* NumPy and ipykernel must be present from the first start
* Users must be able to add a permanent package with one file edit
* The package list must be readable in one place

## Considered Options

* Copy `requirements.txt` into the image during the build and install it with pip
* Install packages when the container starts
* Install packages by hand in the terminal

## Decision Outcome

Chosen option: "copy `requirements.txt` into the image during the build", because the packages are then always present, and the list is a single file that users edit before a rebuild.

### Consequences

* Good, because packages are present after every build.
* Good, because the list is in one file that users can read.
* Bad, because a rebuild is needed for every package change.
* Bad, because the versions are not pinned, so results can change over time (see R-01 in [arc42 §11](../02-arc42/11-risks-and-technical-debt.md)).

### Confirmation

`.devcontainer/Dockerfile` copies `requirements.txt` and runs `pip install -r` on it during the build. `requirements.txt` lists `numpy` and `ipykernel`, one per line.

## Pros and Cons of the Options

### Install packages when the container starts

* Good, because the image builds faster.
* Bad, because every start needs network access, and the environment can differ between starts (inferred).
* Why not: (inferred) the repository wants the packages present from the start.

### Install packages by hand in the terminal

* Good, because nothing needs editing.
* Bad, because the packages are lost on rebuild and are not shared with other users.
* Why not: the README marks this as temporary.

## More Information

Backfilled on 2026-12-05 from the code and converted to MADR on 2026-12-06. Evidence: `requirements.txt`, `.devcontainer/Dockerfile`, `README.md`; both were added in commit `6bc5834` (2026-11-17). The original reasoning was not recorded; points marked (inferred) are reconstructed.
