# Requirements Traceability Matrix

The requirements come from [README.md](../../README.md) and [CLAUDE.md](../../CLAUDE.md), and a
few from the config files (marked `Inferred from code`). The repository has no issue tracker and
no requirements document. This matrix was traced against commit `3276861` on 2026-12-06. The IDs
FR-01 to FR-07 and NFR-01 to NFR-03 are carried over from the earlier matrix; FR-08, FR-09, NFR-04
and NFR-05 are new.

**Status legend:** `Implemented` (code exists and does what the requirement says) ·
`Partial` (some of it exists) · `Not implemented` (stated but missing in code) ·
`Unverified` (code exists, but reading it cannot tell whether it works) · `Removed`
(dropped, kept for history).

## Functional requirements

| ID | Requirement | Source | Design | Implementation | Verification | Status |
|----|-------------|--------|--------|----------------|--------------|--------|
| FR-01 | Provide a Python 3.13 environment in a Docker container. | `README.md` | [§4](../02-arc42/04-solution-strategy.md), [ADR-0002](../04-adr/0002-use-docker-dev-container.md), [ADR-0003](../04-adr/0003-python-3-13-devcontainer-base-image.md) | `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| FR-02 | Preinstall numpy and ipykernel in the image. | `README.md` | [§5](../02-arc42/05-building-block-view.md), [ADR-0004](../04-adr/0004-bake-requirements-into-image.md) | `requirements.txt`, `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| FR-03 | The smoke-test script prints the NumPy version, `a + b`, `a @ b` and the mean of `a`. | `README.md` | [§6 Scenario 2](../02-arc42/06-runtime-view.md#scenario-2-run-the-smoke-test) | `hello_numpy.py` | None (no automated test) | Implemented |
| FR-04 | Open the environment in VS Code with the Dev Containers extension and the venv interpreter. | `README.md` | [§6 Scenario 1](../02-arc42/06-runtime-view.md#scenario-1-open-the-project-in-vs-code), [§7](../02-arc42/07-deployment-view.md) | `.devcontainer/devcontainer.json` | None (no automated test) | Implemented |
| FR-05 | Let users add permanent packages by editing `requirements.txt` and rebuilding. | `README.md` | [ADR-0004](../04-adr/0004-bake-requirements-into-image.md) | `requirements.txt`, `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| FR-06 | Allow running without VS Code, with `docker build` and `docker run`. | `README.md` | [§6 Scenario 3](../02-arc42/06-runtime-view.md#scenario-3-run-without-vs-code), [§7](../02-arc42/07-deployment-view.md) | `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| FR-07 | Install build tools so that packages which compile from source can install. | `README.md` | [§8 Build tools](../02-arc42/08-crosscutting-concepts.md#build-tools) | `.devcontainer/Dockerfile` | None (no automated test) | Implemented |
| FR-08 | Run Jupyter notebooks in the container, with the venv kernel. | `README.md` | [§5](../02-arc42/05-building-block-view.md), [ADR-0002](../04-adr/0002-use-docker-dev-container.md) | `requirements.txt` (ipykernel), `.devcontainer/devcontainer.json` (Jupyter extension) | None (no automated test) | Implemented |
| FR-09 | Debug Python files from VS Code, with the Python debugger. | `README.md` | [§6 Scenario 1](../02-arc42/06-runtime-view.md#scenario-1-open-the-project-in-vs-code) | `.devcontainer/devcontainer.json` (debugpy extension) | None (no automated test) | Implemented |

## Non-functional requirements

| ID | Requirement | Source | Design | Implementation | Verification | Status |
|----|-------------|--------|--------|----------------|--------------|--------|
| NFR-01 | Keep `/opt/venv/bin` first on PATH in plain shells, login shells and VS Code terminals. | `CLAUDE.md` | [ADR-0005](../04-adr/0005-venv-at-opt-venv-first-on-path.md), [§8](../02-arc42/08-crosscutting-concepts.md#python-environment-rule) | `.devcontainer/Dockerfile`, `.devcontainer/venv-path.sh`, `.devcontainer/devcontainer.json` | None (no automated test) | Unverified |
| NFR-02 | Work on arm64 and x86_64 hosts. | `README.md` | [§10 QS-04](../02-arc42/10-quality-requirements.md#quality-scenarios), [ADR-0002](../04-adr/0002-use-docker-dev-container.md) | `.devcontainer/Dockerfile` | None (no automated test) | Unverified |
| NFR-03 | Keep project files on the host when the container is removed. | `README.md` | [§8 Persistence](../02-arc42/08-crosscutting-concepts.md#persistence) | `README.md` (the bind mount is set by VS Code, not in the repository) | None (no automated test) | Unverified |
| NFR-04 | The setup needs only Docker and VS Code on the host. | `README.md` | [§1 Quality goals](../02-arc42/01-introduction-and-goals.md#quality-goals), [§10 QS-01](../02-arc42/10-quality-requirements.md#quality-scenarios), [ADR-0002](../04-adr/0002-use-docker-dev-container.md) | `.devcontainer/devcontainer.json`, `.devcontainer/Dockerfile` | None (no automated test) | Unverified |
| NFR-05 | Python and pip packages stay in the container, and the host Python is not changed. | Inferred from code | [§10 QS-03](../02-arc42/10-quality-requirements.md#quality-scenarios), [ADR-0002](../04-adr/0002-use-docker-dev-container.md) | `.devcontainer/Dockerfile` | None (no automated test) | Implemented |

## Coverage summary

| Measure | Count |
|---------|-------|
| Requirements | 14 (9 FR, 5 NFR) |
| With an automated test | 0 |
| Implemented / Partial / Not implemented / Unverified / Removed | 10 / 0 / 0 / 4 / 0 |

## Gaps

- **No automated test:** every requirement (no test file exists in the repository).
- **Unverified:** NFR-01, NFR-02, NFR-03 and NFR-04 need a real build or a real shell to confirm.
  Reading the files cannot show whether the image builds on arm64, or whether a login shell
  keeps the venv first.
- **Not configured:** no linter or formatter (`CLAUDE.md`).
- **Not pinned:** `requirements.txt` has no versions, so a reproducible install is not
  guaranteed. This is not a stated requirement, but the setup implies it (R-01 in
  [§11](../02-arc42/11-risks-and-technical-debt.md)).
- **Documented but not checked:** the README says the first build downloads about 1.9 GB.
