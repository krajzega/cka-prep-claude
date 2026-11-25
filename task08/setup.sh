#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t08
kubectl delete pc high-priority --ignore-not-found
kubectl apply -f - <<'EOT'
apiVersion: scheduling.k8s.io/v1
kind: PriorityClass
metadata: {name: user-a}
value: 5000
---
apiVersion: scheduling.k8s.io/v1
kind: PriorityClass
metadata: {name: user-b}
value: 20000
EOT
kubectl -n t08 create deployment critical --image=nginx:1.26 --replicas=2
kubectl -n t08 rollout status deploy/critical --timeout=120s
