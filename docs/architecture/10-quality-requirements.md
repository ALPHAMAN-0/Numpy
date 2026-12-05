# 10. Quality requirements

## Quality tree

```mermaid
flowchart TD
    Q["Quality"]
    Q --> Usability["Usability"]
    Q --> Reproducibility["Reproducibility"]
    Q --> Isolation["Isolation"]
    Q --> Portability["Portability"]
    Usability --> Setup["Setup needs only Docker and VS Code"]
    Reproducibility --> Rebuild["Packages in requirements.txt present after rebuild"]
    Isolation --> Host["Python and packages stay in the container"]
    Portability --> Arch["arm64 and x86_64 hosts"]
```

## Quality scenarios

| ID | Quality | Scenario | Measure | Status |
|----|---------|----------|---------|--------|
| QS-01 | Usability | A new user opens the folder in VS Code and reopens it in the container. | Container starts, and `python hello_numpy.py` runs. | Not tested here |
| QS-02 | Reproducibility | A maintainer adds a line to requirements.txt and rebuilds. | The package is importable after the rebuild. | Not tested here |
| QS-03 | Isolation | A user runs pip install in the container. | Host Python is unchanged. | By design (Dockerfile) |
| QS-04 | Portability | A user on arm64 or x86_64 builds the image. | Build succeeds on both. | README claim, not verified |

The README gives an expected first-build download of about 1.9 GB. That is a documented
estimate, not a measured limit.
