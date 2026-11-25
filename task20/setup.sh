#!/usr/bin/env bash
set -eo pipefail
source "$(dirname "$0")/../lib.sh"
fresh_ns t20
rm -f /etc/kubernetes/manifests/static-web.yaml
echo "Gotowe: ns t20 istnieje."
