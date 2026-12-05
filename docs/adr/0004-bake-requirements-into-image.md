# ADR-0004: Bake project packages into the image at build time

**Date**: unknown
**Status**: accepted
**Deciders**: repository maintainers
**Backfilled**: yes, reconstructed from the code on 2026-12-05. The original decision date is
unknown.

## Context
The project needs NumPy and ipykernel from the first start. The README asks users to add
permanent packages to a list and rebuild. Packages installed by hand in the terminal are lost on
rebuild ([requirements.txt](../../requirements.txt), [README.md](../../README.md)).

## Decision
We copy `requirements.txt` into the image during the build and install it with pip into the venv.

## Alternatives Considered
### Alternative 1: Install packages at container start
- **Pros**: Faster rebuild.
- **Cons**: Every start needs network. The environment can differ between starts.
- **Why not**: (inferred) The repo wants the packages present from the start.

### Alternative 2: Install packages by hand in the terminal
- **Pros**: Nothing to edit.
- **Cons**: Lost on rebuild. Not shared with other users.
- **Why not**: The README marks this as temporary.

## Consequences
### Positive
- Packages are always present after a build.
- The list is in one file that users can read.

### Negative
- A rebuild is needed for every package change.
- Versions are not pinned, so results can change over time.

### Risks
- Unpinned versions. See risk R-01 in [section 11](../architecture/11-risks-and-technical-debt.md).
