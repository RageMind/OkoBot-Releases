#!/bin/bash
set -euo pipefail
[[ $EUID == 0 && -s /opt/okobot/.env ]] || { echo 'Требуется установка OkoBot 0.1.0 и root'; exit 1; }
systemd-run --collect --unit=okobot-update /bin/bash -ec '
  set -eu
  umask 077
  dir=$(mktemp -d)
  trap "rm -rf -- $dir" EXIT
  cd "$dir"
  curl -fsSL --retry 3 https://raw.githubusercontent.com/RageMind/OkoBot-Releases/main/OkoBot-0.2.0-r1.tar.gz -o pkg
  echo "e0082babf6f9859c03184f812abbcf13f720f89f713be8c883ee434688e1e6fc  pkg" | sha256sum -c -
  tar xzf pkg
  bash update.sh
'
echo 'Установка в фоне. Журнал: journalctl -fu okobot-update'
