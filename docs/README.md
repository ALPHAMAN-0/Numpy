# Numpy documentation

This folder holds the design documents for the Numpy repository. The repository is a
Docker dev container for Python 3.13 and NumPy, plus one example script.

## What is here

| Folder or file | Holds |
|----------------|-------|
| [architecture/README.md](architecture/README.md) | Architecture notes in the arc42 structure (12 sections) |
| [adr/README.md](adr/README.md) | Architecture Decision Records (why the setup looks the way it does) |
| [requirements/traceability-matrix.md](requirements/traceability-matrix.md) | Requirements, their design, code and tests |

Other project notes stay at the repository root: [README.md](../README.md) (user guide),
[ARCHITECTURE.md](../ARCHITECTURE.md), [CLAUDE.md](../CLAUDE.md) and the component notes
[DevContainer.md](../DevContainer.md) and [Repo_Root.md](../Repo_Root.md).

## Docs as code

- The docs live in this repository, next to the code they describe.
- They are Markdown files. Diagrams use Mermaid, which GitHub renders.
- A change to the code that changes the design updates the docs in the same pull request.
- A new architectural decision gets a new ADR. An accepted ADR is never rewritten. To change
  it, write a new ADR that supersedes it and mark the old one as superseded.
- Every new requirement gets a row in the traceability matrix.
