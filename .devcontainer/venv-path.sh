# Installed as /etc/profile.d/zz-venv.sh (runs after the base image's 00-restore-env.sh).
# Login shells rebuild PATH and put /usr/local/bin (system Python, no project
# packages) first. Move the project venv back to the very front.
PATH=$(printf '%s' ":$PATH:" | sed -e 's#:/opt/venv/bin:#:#g' -e 's#^:##' -e 's#:$##')
export PATH="/opt/venv/bin${PATH:+:$PATH}"
