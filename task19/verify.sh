#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t19
ok "helm dostępny" command -v helm
eq "release web deployed" "web" "$(helm list -n $NS --deployed -q 2>/dev/null)"
rev=$(helm history web -n $NS 2>/dev/null | tail -n +2 | wc -l)
ok "co najmniej 2 rewizje" test "$rev" -ge 2
kubectl -n $NS rollout status deploy/web-mychart --timeout=90s >/dev/null 2>&1
eq "replicaCount 3" "3" "$(jp -n $NS get deploy web-mychart -o jsonpath='{.spec.replicas}')"
eq "3 repliki gotowe" "3" "$(jp -n $NS get deploy web-mychart -o jsonpath='{.status.readyReplicas}')"
eq "Service NodePort" "NodePort" "$(jp -n $NS get svc web-mychart -o jsonpath='{.spec.type}')"
result
