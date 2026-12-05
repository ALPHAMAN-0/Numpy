---
status: accepted
date: 2026-12-05
decision-makers: project maintainers
---

# Use Markdown Architectural Decision Records

## Context and Problem Statement

The Python environment rests on several linked choices: Docker, the base image, the package list and the PATH rules. Their reasons are spread across the Dockerfile, the devcontainer config and the notes at the repository root, so the reasons are hard to recover. How should decisions be recorded so they stay next to the code and are easy to review?

## Decision Drivers

* Records must sit next to the code and change with it
* Each record must show the options and trade-offs, not only the result
* Plain text that GitHub shows without extra tools

## Considered Options

* MADR (Markdown Architectural Decision Records) in `docs/04-adr/`
* Nygard-style ADRs
* A wiki page outside the repository
* No written records

## Decision Outcome

Chosen option: "MADR in `docs/04-adr/`", because it is plain Markdown that lives in the repository, is reviewed with the code, and records options and trade-offs, not only the result.

### Consequences

* Good, because every significant decision has a dated, reviewable record.
* Good, because new contributors can read why the setup is the way it is.
* Bad, because each significant change needs a short extra document.

### Confirmation

A change to the image, the devcontainer config or the PATH rules comes with a new ADR, or with an update to the affected docs, in the same commit (or pull request) as the code change. The [ADR index](README.md) lists every record.

## Pros and Cons of the Options

### Nygard-style ADRs

* Good, because each record is short (inferred).
* Bad, because it has no standard place for the options that were considered (inferred).

### A wiki page outside the repository

* Good, because it is easy to edit in a browser (inferred).
* Bad, because it is not versioned with the code and can drift from it (inferred).

### No written records

* Good, because it needs no effort (inferred).
* Bad, because the reasons for the setup are lost when the people who made the choices move on (inferred).

## More Information

This record replaces the Nygard-format record `0001-record-architecture-decisions.md`, which was written on 2026-12-05. It keeps the same number and the same decision, and changes only the format. Evidence: commit `3276861` (2026-12-05), which added the first records. The other records are backfilled from the code, see the [ADR index](README.md). MADR: https://adr.github.io/madr/
