#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t17-prod
D=/root/work/t17
rm -rf $D; mkdir -p $D/base $D/overlays/prod
cat > $D/base/deployment.yaml <<'EOT'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  replicas: 1
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
      - name: nginx
        image: nginx:1.25
EOT
cat > $D/base/kustomization.yaml <<'EOT'
resources:
- deployment.yaml
EOT
echo "Gotowe: base w /root/work/t17/base, pusty katalog overlays/prod."
