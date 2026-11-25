#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t04
eq "PVC Bound" "Bound" "$(jp -n $NS get pvc data-pvc -o jsonpath='{.status.phase}')"
eq "PVC -> pv-data" "pv-data" "$(jp -n $NS get pvc data-pvc -o jsonpath='{.spec.volumeName}')"
eq "storageClass manual" "manual" "$(jp -n $NS get pvc data-pvc -o jsonpath='{.spec.storageClassName}')"
eq "request 2Gi" "2Gi" "$(jp -n $NS get pvc data-pvc -o jsonpath='{.spec.resources.requests.storage}')"
eq "Pod Running" "Running" "$(jp -n $NS get pod web -o jsonpath='{.status.phase}')"
eq "Pod używa data-pvc" "data-pvc" "$(jp -n $NS get pod web -o jsonpath='{.spec.volumes[0].persistentVolumeClaim.claimName}')"
eq "mountPath" "/usr/share/nginx/html" "$(jp -n $NS get pod web -o jsonpath='{.spec.containers[0].volumeMounts[0].mountPath}')"
result
