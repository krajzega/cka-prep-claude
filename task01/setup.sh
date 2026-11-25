#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t01
kubectl -n t01 create deployment web --image=nginx:1.25 --replicas=3
kubectl -n t01 rollout status deploy/web --timeout=120s
kubectl -n t01 set image deploy/web nginx=nginx:does-not-exist
echo "Gotowe: Deployment web w ns t01 jest po wadliwej aktualizacji."
