#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t10
P=backend-allow
eq "podSelector app=backend" "backend" "$(jp -n $NS get netpol $P -o jsonpath='{.spec.podSelector.matchLabels.app}')"
eq "policyTypes Ingress" "Ingress" "$(jp -n $NS get netpol $P -o jsonpath='{.spec.policyTypes[*]}')"
eq "from role=frontend" "frontend" "$(jp -n $NS get netpol $P -o jsonpath='{.spec.ingress[0].from[0].podSelector.matchLabels.role}')"
eq "jedna reguła ingress" "1" "$(jp -n $NS get netpol $P -o jsonpath='{.spec.ingress[*].from[*]}' | grep -o podSelector | wc -l)"
eq "port 80" "80" "$(jp -n $NS get netpol $P -o jsonpath='{.spec.ingress[0].ports[0].port}')"
eq "protokół TCP" "TCP" "$(jp -n $NS get netpol $P -o jsonpath='{.spec.ingress[0].ports[0].protocol}')"
result
