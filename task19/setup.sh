#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t19
if ! command -v helm >/dev/null; then
  echo "Instaluję helm..."
  curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
fi
D=/root/work/t19; rm -rf $D; mkdir -p $D
helm create $D/mychart >/dev/null
echo "Gotowe: lokalny chart w $D/mychart (domyślne: replicaCount=1, service.type=ClusterIP)."
