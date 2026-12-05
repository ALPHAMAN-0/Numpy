# ADR-0005: Keep the venv at /opt/venv first on PATH

**Date**: unknown
**Status**: accepted
**Deciders**: repository maintainers
**Backfilled**: yes, reconstructed from the code on 2026-12-05. The original decision date is
unknown.

## Context
The base image's login profile moves /usr/local/bin to the front of PATH. That puts the system
Python first, and it has no project packages. VS Code terminals and login shells read this
profile ([.devcontainer/Dockerfile](../../.devcontainer/Dockerfile),
[.devcontainer/venv-path.sh](../../.devcontainer/venv-path.sh)).

## Decision
We keep /opt/venv/bin first on PATH in three places: the Dockerfile ENV line, a profile script
named zz-venv.sh, and `remoteEnv.PATH` in [.devcontainer/devcontainer.json](../../.devcontainer/devcontainer.json).

## Alternatives Considered
### Alternative 1: Set PATH only in the Dockerfile ENV line
- **Pros**: One place only.
- **Cons**: Login shells and VS Code terminals reset PATH, so they get the system Python.
- **Why not**: The repo notes say this leads to missing NumPy in VS Code terminals ([CLAUDE.md](../../CLAUDE.md)).

### Alternative 2: Call /opt/venv/bin/python by full path everywhere
- **Pros**: No PATH work.
- **Cons**: Users must type the full path. pip and other tools still need PATH.
- **Why not**: (inferred) Less convenient for terminal use.

## Consequences
### Positive
- `python` and `pip` always mean the venv, in all shells.

### Negative
- The same rule is repeated in three files. Changes must touch all three.

### Risks
- A base image change can alter the profile order. See risk R-04 in
  [section 11](../architecture/11-risks-and-technical-debt.md).
