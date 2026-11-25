#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t09
N=$(kubectl get nodes -l disk=ssd -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)
eq "Pod Running" "Running" "$(jp -n $NS get pod gpu-pod -o jsonpath='{.status.phase}')"
eq "Pod na węźle disk=ssd" "$N" "$(jp -n $NS get pod gpu-pod -o jsonpath='{.spec.nodeName}')"
eq "nodeSelector disk=ssd" "ssd" "$(jp -n $NS get pod gpu-pod -o jsonpath='{.spec.nodeSelector.disk}')"
eq "toleration dedicated=gpu" "gpu" "$(jp -n $NS get pod gpu-pod -o jsonpath='{.spec.tolerations[?(@.key=="dedicated")].value}')"
eq "taint nadal na węźle" "gpu" "$(jp get node "$N" -o jsonpath='{.spec.taints[?(@.key=="dedicated")].value}')"
result
