#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t04
kubectl delete pv pv-data --ignore-not-found
kubectl apply -f - <<'EOT'
apiVersion: v1
kind: PersistentVolume
metadata:
  name: pv-data
spec:
  capacity:
    storage: 5Gi
  accessModes: [ReadWriteOnce]
  persistentVolumeReclaimPolicy: Retain
  storageClassName: manual
  hostPath:
    path: /mnt/t04-data
    type: DirectoryOrCreate
EOT
echo "Gotowe: PV pv-data (5Gi, storageClass manual)."
