#!/usr/bin/env bash
set -eo pipefail
source "$(dirname "$0")/../lib.sh"; need_worker
W=$(worker_node)
mkdir -p /opt/t14; rm -f /opt/t14/cause.txt
ssh -o StrictHostKeyChecking=no -o ConnectTimeout=5 "$W" 'systemctl stop kubelet && systemctl disable kubelet' 2>/dev/null \
  || { echo "Nie mogę połączyć się przez ssh z $W"; exit 1; }
echo "Czekam aż $W przejdzie w NotReady (do ~2 min)..."
for i in $(seq 1 24); do
  s=$(kubectl get node "$W" -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}')
  [ "$s" != "True" ] && break; sleep 5
done
kubectl get nodes
