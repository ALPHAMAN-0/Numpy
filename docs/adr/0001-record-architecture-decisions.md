# ADR-0001: Record architecture decisions

**Date**: unknown
**Status**: accepted
**Deciders**: repository maintainers
**Backfilled**: yes, reconstructed from the code on 2026-12-05. The original decision date is
unknown.

## Context
The repository sets up a Python environment with several linked choices: Docker, the base image,
the package list and the PATH rules. The reasons for them are spread across the Dockerfile, the
devcontainer config and the notes at the root. A short record per decision keeps the reasons in
one place.

## Decision
We record architecture decisions as short Markdown files in `docs/adr/`, in the Nygard format,
with one file per decision and a numbered name.

## Alternatives Considered
### Alternative 1: Keep the reasons only in the root notes
- **Pros**: No new files. The root notes already exist.
- **Cons**: The notes mix setup steps with reasons. Decisions are hard to find and change.
- **Why not**: (inferred) The root files are written for AI assistants and users, not as a decision log.

### Alternative 2: Use no written record
- **Pros**: Least effort.
- **Cons**: Future changes lose their reasons.
- **Why not**: (inferred) The repo's own notes ask for documented rules, so a record fits better.

## Consequences
### Positive
- Each decision has one file and a clear status.
- New decisions follow the same format.

### Negative
- Extra files to keep up to date.

### Risks
- ADRs can drift from the code if they are not updated in the same pull request.
