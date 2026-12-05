# 10. Quality requirements

The quality scenarios describe what each quality goal from [§1](01-introduction-and-goals.md)
means in practice. The non-functional requirements they relate to are in the
[RTM](../05-rtm/README.md#non-functional-requirements).

## Quality tree

```mermaid
flowchart LR
    Q["Quality"]
    Q --> Usability["Usability"]
    Q --> Reliability["Reliability"]
    Q --> Security["Security"]
    Q --> Portability["Portability"]
    Usability --> QS01["QS-01"]
    Reliability --> QS02["QS-02"]
    Reliability --> QS05["QS-05"]
    Security --> QS03["QS-03"]
    Portability --> QS04["QS-04"]
```

## Quality scenarios

Each scenario reads source, stimulus, response.

| ID | Quality | Scenario | Measure | Related requirement |
|----|---------|----------|---------|---------------------|
| QS-01 | Usability | A new user opens the folder in VS Code and reopens it in the container. | The container starts, and `python hello_numpy.py` prints the output in the README. Not tested here. | NFR-04 ([RTM](../05-rtm/README.md#non-functional-requirements)) |
| QS-02 | Reliability | A maintainer adds a line to `requirements.txt` and rebuilds the container. | The package is importable after the rebuild. Target not defined; not tested here. | FR-05 ([RTM](../05-rtm/README.md#functional-requirements)) |
| QS-03 | Security | A user runs `pip install` in the container. | The host Python is unchanged. By design (`.devcontainer/Dockerfile`), not tested. | NFR-05 ([RTM](../05-rtm/README.md#non-functional-requirements)) |
| QS-04 | Portability | A user on arm64 or x86_64 builds the image. | The build succeeds on both. README claim, not verified. | NFR-02 ([RTM](../05-rtm/README.md#non-functional-requirements)) |
| QS-05 | Reliability | A developer opens a login shell or a VS Code terminal and runs `which python`. | The result is `/opt/venv/bin/python`. Not tested here. | NFR-01 ([RTM](../05-rtm/README.md#non-functional-requirements)) |

The README gives an expected first-build download of about 1.9 GB. That is a documented estimate,
not a measured limit.

**Evidence:** `README.md`, `.devcontainer/Dockerfile`, `.devcontainer/venv-path.sh`,
`.devcontainer/devcontainer.json`, `requirements.txt`
