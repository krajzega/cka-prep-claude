#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t13
kubectl apply -f - <<'EOT'
apiVersion: v1
kind: ConfigMap
metadata: {name: app-config, namespace: t13}
data: {MODE: prod}
---
apiVersion: apps/v1
kind: Deployment
metadata: {name: broken, namespace: t13}
spec:
  replicas: 2
  selector: {matchLabels: {app: broken}}
  template:
    metadata: {labels: {app: broken}}
    spec:
      nodeSelector: {disktype: nvme}
      containers:
      - name: web
        image: nginx:1.26
        env:
        - name: MODE
          valueFrom:
            configMapKeyRef: {name: app-conf, key: MODE}
EOT
