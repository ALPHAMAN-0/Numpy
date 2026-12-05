# Requirements traceability matrix

## 1. Sources and legend

Requirements come from [README.md](../../README.md) and [CLAUDE.md](../../CLAUDE.md). Some are
inferred from the config files. The repository has no issue tracker and no requirements document.

| Status | Meaning |
|--------|---------|
| Implemented | The code or config does what the requirement says. |
| Partial | Some of the requirement is in the code. |
| Not implemented | Described in the docs but missing in the code. |
| Unverified | Cannot tell from static reading. Needs a real build or run. |

## 2. Main table

| ID | Requirement | Source | Design (arc42 / ADR) | Implementation | Verification | Status |
|----|-------------|--------|----------------------|----------------|--------------|--------|
| FR-01 | Provide a Python 3.13 environment in a Docker container. | `README.md` | [§4](../architecture/04-solution-strategy.md), [ADR-0002](../adr/0002-use-docker-dev-container.md), [ADR-0003](../adr/0003-python-3-13-devcontainer-base-image.md) | `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| FR-02 | Preinstall numpy and ipykernel in the image. | `README.md` | [§5](../architecture/05-building-block-view.md), [ADR-0004](../adr/0004-bake-requirements-into-image.md) | `requirements.txt`, `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| FR-03 | Smoke-test script prints the NumPy version, a + b, a @ b and the mean of a. | `README.md` | [§6](../architecture/06-runtime-view.md) | `hello_numpy.py` | None (no automated test) | Implemented |
| FR-04 | Open the environment in VS Code with the Dev Containers extension and the venv interpreter. | `README.md` | [§6](../architecture/06-runtime-view.md), [§7](../architecture/07-deployment-view.md) | `.devcontainer/devcontainer.json` | None (no automated test) | Implemented |
| FR-05 | Let users add permanent packages by editing requirements.txt and rebuilding. | `README.md` | [ADR-0004](../adr/0004-bake-requirements-into-image.md) | `requirements.txt`, `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| FR-06 | Allow running without VS Code using docker build and docker run. | `README.md` | [§7](../architecture/07-deployment-view.md) | `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| FR-07 | Install build tools so packages that compile from source can install. | `README.md` | [§8](../architecture/08-crosscutting-concepts.md) | `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| NFR-01 | Keep /opt/venv first on PATH in plain shells, login shells and VS Code terminals. | `CLAUDE.md` | [ADR-0005](../adr/0005-venv-at-opt-venv-first-on-path.md) | `.devcontainer/Dockerfile`, `.devcontainer/venv-path.sh`, `.devcontainer/devcontainer.json` | None (no automated test) | Unverified |
| NFR-02 | Work on arm64 and x86_64 hosts. | `README.md` | [§10](../architecture/10-quality-requirements.md), [ADR-0002](../adr/0002-use-docker-dev-container.md) | `.devcontainer/Dockerfile` | None (no automated test) | Unverified |
| NFR-03 | Keep project files on the host when the container is removed. | `README.md` | [§8](../architecture/08-crosscutting-concepts.md) | `.devcontainer/devcontainer.json` (workspace mount set by VS Code) | None (no automated test) | Unverified |

## 3. Coverage summary

- Requirements: 10 (7 FR, 3 NFR).
- With automated tests: 0.
- Implemented: 7. Unverified: 3. Partial: 0. Not implemented: 0.

## 4. Gaps

- No automated tests for any requirement. No test files exist in the repository.
- No linter or formatter is configured ([CLAUDE.md](../../CLAUDE.md)).
- NFR-01 to NFR-03 depend on a real build. Static reading cannot confirm them.
- Packages are not pinned in [requirements.txt](../../requirements.txt), so a reproducible install
  is not guaranteed. This is not a stated requirement, but the setup implies it.
- Documented but not checked: the README says the first build downloads about 1.9 GB.
