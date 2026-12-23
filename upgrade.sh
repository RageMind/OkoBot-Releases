#!/bin/bash
set -euo pipefail
[[ $EUID == 0 && -s /opt/okobot/.env ]] || { echo 'Требуется установка OkoBot 0.1.0 и root'; exit 1; }
systemd-run --collect --unit=okobot-update /bin/bash -ec '
  set -eu
  umask 077
  dir=$(mktemp -d)
  trap "rm -rf -- $dir" EXIT
  cd "$dir"
  curl -fsSL --retry 3 https://raw.githubusercontent.com/RageMind/OkoBot-Releases/main/OkoBot-0.2.0.tar.gz -o pkg
  echo "bf1378ae93e4d7a15ac545d6218111cbdf19b131d97646067a3c2562e27d25dd  pkg" | sha256sum -c -
  tar xzf pkg
  bash update.sh
'
echo 'Установка в фоне. Журнал: journalctl -fu okobot-update'
