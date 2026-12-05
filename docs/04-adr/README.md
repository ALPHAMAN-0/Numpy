# Architecture Decision Records

This folder records the significant technical decisions of the Numpy dev container in the
[MADR](https://adr.github.io/madr/) format: one file per decision, numbered, never deleted.

| ADR | Title | Status | Date |
|-----|-------|--------|------|
| [0001](0001-use-markdown-architectural-decision-records.md) | Use Markdown Architectural Decision Records | accepted | 2026-12-05 |
| [0002](0002-use-docker-dev-container.md) | Use a Docker dev container for the Python environment | accepted | 2026-11-17 |
| [0003](0003-python-3-13-devcontainer-base-image.md) | Use the Microsoft Python 3.13 devcontainer base image | accepted | 2026-11-17 |
| [0004](0004-bake-requirements-into-image.md) | Bake project packages into the image at build time | accepted | 2026-11-17 |
| [0005](0005-venv-at-opt-venv-first-on-path.md) | Keep the venv at /opt/venv first on PATH | accepted | 2026-11-17 |

## Adding a decision

1. Copy [template.md](template.md) to the next free number: `NNNN-short-title.md`.
2. Fill it in with `status: proposed` and add it in the same commit (or pull request) as the
   code change.
3. Set `status: accepted` when the change is on `main`, and add a row to this table and to
   [arc42 §9](../02-arc42/09-architecture-decisions.md).
4. To change an accepted decision, write a new ADR and set the old one to
   `superseded by ADR-NNNN`. Do not edit the old ADR's content.
