# Architecture (arc42)

The Python-Dev Environment is a Docker dev container. It runs Python 3.13 with NumPy and
ipykernel in a virtual environment at `/opt/venv`, and VS Code or a plain terminal runs it. It
is a development environment, not an application. The only code is the example script
`hello_numpy.py`. The architecture is described in the 12 arc42 sections below, and the
diagrams live in the [C4 model](../03-c4-model/README.md).

| § | Section | Summary for this project |
|---|---------|--------------------------|
| 1 | [Introduction and goals](01-introduction-and-goals.md) | A Python and NumPy setup that needs only Docker and VS Code |
| 2 | [Architecture constraints](02-architecture-constraints.md) | Docker, the Microsoft Python 3.13 base image, and no sudo for pip |
| 3 | [Context and scope](03-context-and-scope.md) | The developer, VS Code, Docker, the image registry, pip and apt |
| 4 | [Solution strategy](04-solution-strategy.md) | Docker dev container, packages baked into the image, venv first on PATH |
| 5 | [Building block view](05-building-block-view.md) | Devcontainer config, Dockerfile, requirements list and smoke-test script |
| 6 | [Runtime view](06-runtime-view.md) | Opening in VS Code, running the smoke test, running without VS Code |
| 7 | [Deployment view](07-deployment-view.md) | The image and container run on the developer's computer; no hosting |
| 8 | [Crosscutting concepts](08-crosscutting-concepts.md) | Non-root user, PATH rule, package management, persistence |
| 9 | [Architecture decisions](09-architecture-decisions.md) | Five MADR records, ADR-0001 to ADR-0005 |
| 10 | [Quality requirements](10-quality-requirements.md) | Usability, reliability, isolation and portability scenarios |
| 11 | [Risks and technical debt](11-risks-and-technical-debt.md) | Unpinned versions, no tests, PATH in three places, old malicious files in history |
| 12 | [Glossary](12-glossary.md) | Terms used in these pages |

## Quick tour

For a 10-minute overview, read §1 (goals), [C4 Level 1](../03-c4-model/01-system-context.md) and
[Level 2](../03-c4-model/02-container.md), then §4 (strategy) and §5 (building blocks).

**Evidence:** `README.md`, `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
`requirements.txt`, `hello_numpy.py`
