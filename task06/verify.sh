#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t06
kubectl -n $NS rollout status deploy/api --timeout=90s >/dev/null 2>&1
eq "3 repliki gotowe" "3" "$(jp -n $NS get deploy api -o jsonpath='{.status.readyReplicas}')"
R='{.spec.template.spec.containers[0].resources'
eq "requests.cpu" "100m" "$(jp -n $NS get deploy api -o jsonpath="$R.requests.cpu}")"
eq "requests.memory" "128Mi" "$(jp -n $NS get deploy api -o jsonpath="$R.requests.memory}")"
eq "limits.cpu" "200m" "$(jp -n $NS get deploy api -o jsonpath="$R.limits.cpu}")"
eq "limits.memory" "256Mi" "$(jp -n $NS get deploy api -o jsonpath="$R.limits.memory}")"
eq "quota requests.cpu bez zmian" "1" "$(jp -n $NS get quota compute -o jsonpath='{.spec.hard.requests\.cpu}')"
eq "quota limits.memory bez zmian" "2Gi" "$(jp -n $NS get quota compute -o jsonpath='{.spec.hard.limits\.memory}')"
result
