#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t05
kubectl -n $NS rollout status deploy/legacy-app --timeout=90s >/dev/null 2>&1
names=$(jp -n $NS get deploy legacy-app -o jsonpath='{.spec.template.spec.containers[*].name}')
ok "kontenery app i log-shipper" bash -c "[[ ' $names ' == *' app '* && ' $names ' == *' log-shipper '* ]]"
eq "wolumen emptyDir" "logs" "$(jp -n $NS get deploy legacy-app -o jsonpath='{.spec.template.spec.volumes[?(@.emptyDir)].name}')"
eq "oba kontenery montują /var/log" "/var/log /var/log" "$(jp -n $NS get deploy legacy-app -o jsonpath='{.spec.template.spec.containers[*].volumeMounts[*].mountPath}')"
sleep 3
ok "log-shipper widzi logi aplikacji" bash -c "kubectl -n $NS logs deploy/legacy-app -c log-shipper --tail=5 | grep -q hello"
result
