# 11. Risks and technical debt

| # | Risk or debt | Evidence | Suggested mitigation |
|---|--------------|----------|----------------------|
| R-01 | Packages are unpinned, so builds can change over time. | `requirements.txt` lists `numpy` and `ipykernel` with no versions. The base image tag `3.13` also floats. | Pin versions, for example with `pip freeze`, and pin the base image to a full tag or digest. |
| R-02 | No automated tests or linter. | [CLAUDE.md](../../CLAUDE.md) says no test suite or linter is configured. | Add a test that runs hello_numpy.py in CI, or a small import check. |
| R-03 | Old git history holds removed malicious files. | [CLAUDE.md](../../CLAUDE.md) says commits before 847de51 contain removed malware. | Do not restore those files. Check clones before use. Consider a history rewrite only with the owner's approval. |
| R-04 | PATH must be set in three places, which is easy to break. | [CLAUDE.md](../../CLAUDE.md), [.devcontainer/venv-path.sh](../../.devcontainer/venv-path.sh), [.devcontainer/devcontainer.json](../../.devcontainer/devcontainer.json) | Keep the comments in the three files in step. Add a check in the Dockerfile build. |
| R-05 | Large image, about 1.9 GB (README claim). | [README.md](../../README.md) | Use a slimmer base image if the packages allow. |
| R-06 | Packages installed in the container are lost on rebuild. | [README.md](../../README.md) | Keep the documented rule: use requirements.txt. |
| R-07 | Example script has no error handling. | `hello_numpy.py` | Acceptable for a smoke test. Add checks if the script grows. |
