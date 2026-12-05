# 11. Risks and technical debt

The list is ordered by priority, highest first. Each item is a real finding from the code or the
history. The IDs are kept from the earlier run and are never reused.

| ID | Risk or debt | Evidence | Impact | Suggested mitigation |
|----|--------------|----------|--------|----------------------|
| R-01 | Versions are not pinned: `numpy` and `ipykernel` have no version, and the base image tag `3.13` floats. | `requirements.txt`, `.devcontainer/Dockerfile` (`FROM ...:3.13`) | Two builds of the same commit can give different packages, so results can change without a code change. | Pin versions (for example from `pip freeze`), and pin the base image to a full tag or digest. |
| R-03 | Git history before commit `847de51` contains files that were removed as malicious (`.vscode/tasks.json`, `public/fonts/*`). | `CLAUDE.md`; commit `847de51` ("remove injected malware") deletes them | Checking out an old commit, or restoring a file from it, could bring the malicious code back. | Do not restore these files. Check a clone before use. Rewrite history only with the owner's approval. |
| R-04 | PATH must be set in three places, which is easy to break. | `.devcontainer/Dockerfile`, `.devcontainer/venv-path.sh`, `.devcontainer/devcontainer.json`, `CLAUDE.md` | A change in one file leaves VS Code terminals with the system Python and no NumPy. | Keep the comments in the three files in step. Check the venv path in a build step. |
| R-02 | No automated tests and no linter. | `CLAUDE.md` (no test suite or linter configured); no test files are tracked | A broken image or script is found only by hand. | Add a test that runs `hello_numpy.py` in CI, or a small import check. |
| R-05 | Large image: about 1.9 GB (README claim). | `README.md` | Slow first build and disk use. | Use a slimmer base image if the packages allow. |
| R-06 | Packages installed by hand are lost on rebuild. | `README.md` | Work done with `pip install` in the terminal disappears after a rebuild. | Keep the documented rule: add permanent packages to `requirements.txt`. |
| R-07 | The example script has no error handling. | `hello_numpy.py` | None for a smoke test. It would matter if the script grows. | Acceptable for now. Add checks if the script grows. |

**Evidence:** `requirements.txt`, `.devcontainer/Dockerfile`, `.devcontainer/venv-path.sh`,
`.devcontainer/devcontainer.json`, `CLAUDE.md`, `README.md`, `hello_numpy.py`, git commit
`847de51`
