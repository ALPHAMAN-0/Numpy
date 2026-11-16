# Python-Dev: Python dev environment for VS Code Dev Containers
FROM mcr.microsoft.com/devcontainers/python:3.13

# Compilers and headers so `pip install` works for packages that build from source
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Virtual environment owned by the `vscode` user, first on PATH,
# so `pip install <anything>` works in the terminal without sudo
ENV VIRTUAL_ENV=/opt/venv
ENV PATH="/opt/venv/bin:${PATH}"
RUN python -m venv /opt/venv && chown -R vscode:vscode /opt/venv \
    # Login shells reset PATH in /etc/profile; put the venv back in front.
    # (VS Code reads its terminal environment from a login shell.)
    && echo 'case ":$PATH:" in *:/opt/venv/bin:*) ;; *) export PATH="/opt/venv/bin:$PATH" ;; esac' \
       > /etc/profile.d/00-venv.sh

# Bake the project's Python packages into the image
USER vscode
COPY --chown=vscode:vscode requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r /tmp/requirements.txt \
    && rm /tmp/requirements.txt
