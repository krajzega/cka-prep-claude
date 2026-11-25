#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t13
kubectl -n $NS rollout status deploy/broken --timeout=90s >/dev/null 2>&1
eq "2 repliki gotowe" "2" "$(jp -n $NS get deploy broken -o jsonpath='{.status.readyReplicas}')"
eq "ConfigMap bez zmian" "prod" "$(jp -n $NS get cm app-config -o jsonpath='{.data.MODE}')"
eq "brak nodeSelector" "" "$(jp -n $NS get deploy broken -o jsonpath='{.spec.template.spec.nodeSelector}')"
eq "MODE=prod w kontenerze" "prod" "$(kubectl -n $NS exec deploy/broken -- printenv MODE 2>/dev/null)"
result
