# 12. Glossary

| Term | Definition |
|------|------------|
| ADR | Architecture Decision Record: a short note on one decision, in this repository in MADR format |
| arc42 | Template for architecture documentation with 12 sections (these pages) |
| Base image | The Microsoft Python 3.13 image that the Dockerfile starts from |
| Bind mount | Shares the project folder from the host into the container |
| C4 | Diagram model with four zoom levels (context, container, component, code), see the [C4 model](../03-c4-model/README.md) |
| Dev container | A Docker container set up for development, defined by `.devcontainer/` |
| Dev Containers extension | The VS Code extension that opens a folder inside a dev container |
| ipykernel | Library that lets Jupyter notebooks run Python code |
| MADR | Markdown Architectural Decision Records, the format of the ADRs here |
| NumPy | Python library for arrays and numeric work |
| PATH | Environment variable that lists the folders the shell searches for commands |
| Rebuild Container | VS Code command that builds the image again |
| RTM | Requirements traceability matrix, see [the RTM](../05-rtm/README.md) |
| Smoke test | A quick script that checks the setup works, here `hello_numpy.py` |
| venv | Python virtual environment, here at `/opt/venv` |

**Evidence:** `README.md`, `.devcontainer/Dockerfile`, `hello_numpy.py`, `requirements.txt`
