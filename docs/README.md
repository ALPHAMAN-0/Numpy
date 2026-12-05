# Numpy: documentation

The Numpy repository is a Docker dev container for Python 3.13 and NumPy that opens in VS Code,
plus one example script (`hello_numpy.py`). It is used by learners and developers. There is no
application code.

## The five pillars

| # | Pillar | What it answers | Start here |
|---|--------|-----------------|------------|
| 1 | Docs as Code | How these docs are written, reviewed and kept current | [01-docs-as-code](01-docs-as-code/README.md) |
| 2 | arc42 | The whole architecture, in 12 standard sections | [02-arc42](02-arc42/README.md) |
| 3 | C4 model | Architecture diagrams: context → containers → components → code | [03-c4-model](03-c4-model/README.md) |
| 4 | ADR (MADR) | Why each significant technical decision was made | [04-adr](04-adr/README.md) |
| 5 | RTM | Requirement → design → code → test, and the gaps | [05-rtm](05-rtm/README.md) |

## Where to start

| You are… | Read |
|----------|------|
| New to the project | [arc42 §1 Introduction](02-arc42/01-introduction-and-goals.md), then [C4 Level 1](03-c4-model/01-system-context.md) and [Level 2](03-c4-model/02-container.md) |
| About to change the code | [Docs as Code guide](01-docs-as-code/README.md) and [ADR index](04-adr/README.md) |
| Reviewing or testing | [Traceability matrix](05-rtm/README.md) |
| Running or deploying it | [arc42 §7 Deployment view](02-arc42/07-deployment-view.md) |

## Other documentation

These files sit outside `docs/`, at the repository root. They were not moved.

- [README.md](../README.md): the user guide (install, quick start, troubleshooting).
- [ARCHITECTURE.md](../ARCHITECTURE.md): a short technical overview.
- [CLAUDE.md](../CLAUDE.md): notes for AI coding assistants (commands and rules).
- [DevContainer.md](../DevContainer.md) and [Repo_Root.md](../Repo_Root.md): component notes.
- [Instruction.md](../Instruction.md): the prompt used to generate the architecture notes.

## Status

| Generated | Commit | Scope |
|-----------|--------|-------|
| 2026-12-06 | `3276861` | Whole repository. Migrated the 2026-12-05 docs to the five-pillar layout, re-checked against the code. |
