#!/usr/bin/env bash
set -eo pipefail
source "$(dirname "$0")/../lib.sh"; need_worker
fresh_ns t09
W=$(worker_node)
kubectl taint node "$W" dedicated- >/dev/null 2>&1 || true
kubectl taint node "$W" dedicated=gpu:NoSchedule
kubectl label node "$W" disk=ssd --overwrite
echo "Gotowe: węzeł $W ma taint dedicated=gpu:NoSchedule i etykietę disk=ssd."
