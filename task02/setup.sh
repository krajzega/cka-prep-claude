#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns relative
kubectl -n relative create deployment nodeport-deployment --image=nginx:1.26 --replicas=2
kubectl -n relative rollout status deploy/nodeport-deployment --timeout=120s
echo "Gotowe: Deployment nodeport-deployment w ns relative (bez zadeklarowanego portu)."
