#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t01
kubectl -n $NS rollout status deploy/web --timeout=90s >/dev/null 2>&1
eq "obraz = nginx:1.26" "nginx:1.26" "$(jp -n $NS get deploy web -o jsonpath='{.spec.template.spec.containers[0].image}')"
eq "3 repliki gotowe" "3" "$(jp -n $NS get deploy web -o jsonpath='{.status.readyReplicas}')"
eq "brak niedostępnych replik" "" "$(jp -n $NS get deploy web -o jsonpath='{.status.unavailableReplicas}')"
hist=$(kubectl -n $NS rollout history deploy/web 2>/dev/null | grep -cE '^[0-9]+')
ok "historia ma >= 3 rewizje" test "$hist" -ge 3
result
