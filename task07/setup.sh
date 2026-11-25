#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t07
kubectl apply -f - <<'EOT'
apiVersion: apps/v1
kind: Deployment
metadata: {name: php-apache, namespace: t07}
spec:
  replicas: 1
  selector: {matchLabels: {app: php-apache}}
  template:
    metadata: {labels: {app: php-apache}}
    spec:
      containers:
      - name: web
        image: nginx:1.26
        resources: {requests: {cpu: 200m}, limits: {cpu: 500m}}
EOT
