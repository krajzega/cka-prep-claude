#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t12
SA="system:serviceaccount:t12:deployer"
c(){ kubectl auth can-i "$@" 2>/dev/null; }
eq "SA istnieje" "deployer" "$(jp -n $NS get sa deployer -o jsonpath='{.metadata.name}')"
eq "create deployments = yes" "yes" "$(c create deployments.apps -n $NS --as=$SA)"
eq "patch deployments = yes" "yes" "$(c patch deployments.apps -n $NS --as=$SA)"
eq "delete deployments = no" "no" "$(c delete deployments.apps -n $NS --as=$SA)"
eq "list pods = yes" "yes" "$(c list pods -n $NS --as=$SA)"
eq "create pods = no" "no" "$(c create pods -n $NS --as=$SA)"
eq "list deployments w default = no" "no" "$(c list deployments.apps -n default --as=$SA)"
ok "RoleBinding deployer-binding istnieje" kubectl -n $NS get rolebinding deployer-binding
result
