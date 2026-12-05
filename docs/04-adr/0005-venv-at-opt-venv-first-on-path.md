---
status: accepted
date: 2026-11-17
decision-makers: project maintainers
---

# Keep the venv at /opt/venv first on PATH

## Context and Problem Statement

The base image's login profile moves `/usr/local/bin` to the front of PATH, which puts the system Python first. The system Python has no project packages. VS Code terminals and login shells read this profile. How do we make sure `python` and `pip` always mean the project venv?

## Decision Drivers

* `python` and `pip` must mean the venv in plain shells, login shells and VS Code terminals
* Users should not have to type full paths
* The rule must survive the base image's own profile script

## Considered Options

* Set PATH in three places: the Dockerfile `ENV` line, `/etc/profile.d/zz-venv.sh` and `remoteEnv.PATH`
* Set PATH only in the Dockerfile `ENV` line
* Call `/opt/venv/bin/python` by its full path everywhere

## Decision Outcome

Chosen option: "set PATH in three places", because the `ENV` line covers plain shells and `docker run`, the profile script covers login shells, and `remoteEnv.PATH` covers VS Code. Setting only the `ENV` line leaves login shells and VS Code terminals with the system Python.

### Consequences

* Good, because `python` and `pip` mean the venv in all shells.
* Bad, because the same rule is repeated in three files, and a change must touch all three (see R-04 in [arc42 §11](../02-arc42/11-risks-and-technical-debt.md)).

### Confirmation

`.devcontainer/Dockerfile` sets `ENV PATH="/opt/venv/bin:${PATH}"`, `.devcontainer/venv-path.sh` is copied to `/etc/profile.d/zz-venv.sh`, and `.devcontainer/devcontainer.json` sets `remoteEnv.PATH` to `/opt/venv/bin:${containerEnv:PATH}`. A search for `/opt/venv/bin` in these three files should find all three.

## Pros and Cons of the Options

### Set PATH only in the Dockerfile `ENV` line

* Good, because it is one place only.
* Bad, because login shells and VS Code terminals reset PATH, so they get the system Python. The repository notes say this leaves NumPy missing in VS Code terminals (`CLAUDE.md`).
* Why not: the setup needs NumPy in every terminal.

### Full path to `/opt/venv/bin/python` everywhere

* Good, because no PATH work is needed.
* Bad, because users must type the full path, and pip and other tools still need PATH (inferred).
* Why not: (inferred) it is less convenient for terminal use.

## More Information

Backfilled on 2026-12-05 from the code and converted to MADR on 2026-12-06. Evidence: `.devcontainer/Dockerfile`, `.devcontainer/venv-path.sh`, `.devcontainer/devcontainer.json`, `CLAUDE.md`; the rule was added in commits `6bc5834` and `b506263` (2026-11-17). The original reasoning was not recorded; points marked (inferred) are reconstructed.
