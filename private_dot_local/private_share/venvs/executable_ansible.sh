#!/usr/bin/env -S bash
set -euxo pipefail

# Where to store the python venv
venv="${HOME}/.local/share/venvs/ansible"

[[ -d "${venv}" ]] || uv venv "${venv}" -p python3.13

[[ "${VIRTUAL_ENV:-""}" ]] || source "${venv}/bin/activate"

uv pip install --upgrade \
      ansible-builder \
      'ansible-core<2.17' \
      ansible-lint \
      ansible-navigator \
      dnspython \
      jinja-cli \
      ldap3 \
      pathspec \
      pyOpenSSL \
      PySocks \
      python-dateutil \
      requests \
      resolvelib
uv pip list --exclude ansible-builder --exclude ansible-core \
      --exclude ansible-lint --exclude ansible-navigator --exclude pathspec \
      --exclude resolvelib --outdated | awk "\$2~/[0-9]/ {print \$1}" |
      xargs -r uv pip install --upgrade
ansible-galaxy collection install --upgrade \
      ansible.mariadb \
      ansible.posix \
      'community.general<12.0' \
      community.mysql \
      dellemc.openmanage \
      logicmonitor.integration \
      theforeman.foreman