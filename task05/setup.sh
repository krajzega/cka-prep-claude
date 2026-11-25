#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t05
kubectl apply -f - <<'EOT'
apiVersion: apps/v1
kind: Deployment
metadata: {name: legacy-app, namespace: t05}
spec:
  replicas: 1
  selector: {matchLabels: {app: legacy-app}}
  template:
    metadata: {labels: {app: legacy-app}}
    spec:
      containers:
      - name: app
        image: busybox:1.36
        command:
        - sh
        - -c
        - |
          while true; do echo "hello from app $(date)" >> /var/log/app.log; sleep 2; done
EOT
kubectl -n t05 rollout status deploy/legacy-app --timeout=120s
