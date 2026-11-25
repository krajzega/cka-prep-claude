#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
CP=$(cp_node)
NS=t20
P=static-web-$CP
ok "manifest w /etc/kubernetes/manifests" test -f /etc/kubernetes/manifests/static-web.yaml
for i in $(seq 1 12); do [ "$(jp -n $NS get pod $P -o jsonpath='{.status.phase}')" == Running ] && break; sleep 5; done
eq "Pod $P Running" "Running" "$(jp -n $NS get pod $P -o jsonpath='{.status.phase}')"
eq "to static pod (owner = Node)" "Node" "$(jp -n $NS get pod $P -o jsonpath='{.metadata.ownerReferences[0].kind}')"
eq "obraz nginx:1.26" "nginx:1.26" "$(jp -n $NS get pod $P -o jsonpath='{.spec.containers[0].image}')"
eq "kontener web" "web" "$(jp -n $NS get pod $P -o jsonpath='{.spec.containers[0].name}')"
result
