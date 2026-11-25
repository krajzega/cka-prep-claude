#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t06
kubectl apply -f - <<'EOT'
apiVersion: v1
kind: ResourceQuota
metadata: {name: compute, namespace: t06}
spec:
  hard:
    requests.cpu: "1"
    requests.memory: 1Gi
    limits.cpu: "2"
    limits.memory: 2Gi
EOT
kubectl -n t06 create deployment api --image=nginx:1.26 --replicas=3
echo "Gotowe: Deployment api nie może utworzyć podów (quota wymaga requests/limits)."
