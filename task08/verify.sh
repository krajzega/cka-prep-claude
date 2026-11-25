#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t08
eq "wartość high-priority = 19999" "19999" "$(jp get pc high-priority -o jsonpath='{.value}')"
eq "globalDefault nie true" "" "$(jp get pc high-priority -o jsonpath='{.globalDefault}' | grep true)"
eq "priorityClassName w Deploymencie" "high-priority" "$(jp -n $NS get deploy critical -o jsonpath='{.spec.template.spec.priorityClassName}')"
kubectl -n $NS rollout status deploy/critical --timeout=90s >/dev/null 2>&1
eq "2 repliki gotowe" "2" "$(jp -n $NS get deploy critical -o jsonpath='{.status.readyReplicas}')"
eq "pody mają priorytet 19999" "19999" "$(jp -n $NS get pod -l app=critical -o jsonpath='{.items[0].spec.priority}')"
result
