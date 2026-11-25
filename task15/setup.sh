#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t15
kubectl -n t15 create configmap before-backup --from-literal=k=v
mkdir -p /opt/t15; rm -f /opt/t15/etcd-backup.db
echo "Gotowe: ConfigMap before-backup istnieje; wykonaj backup etcd."
