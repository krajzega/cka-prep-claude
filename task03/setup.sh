#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
for sc in $(kubectl get sc -o name); do kubectl annotate "$sc" storageclass.kubernetes.io/is-default-class=false --overwrite; done
kubectl delete sc local-storage legacy-sc --ignore-not-found
kubectl apply -f - <<'EOT'
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: legacy-sc
  annotations:
    storageclass.kubernetes.io/is-default-class: "true"
provisioner: kubernetes.io/no-provisioner
volumeBindingMode: WaitForFirstConsumer
EOT
echo "Gotowe: jedyną domyślną klasą jest legacy-sc."
