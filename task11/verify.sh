#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t11
I=shop
eq "ingressClassName" "nginx" "$(jp -n $NS get ing $I -o jsonpath='{.spec.ingressClassName}')"
eq "host" "shop.example.com" "$(jp -n $NS get ing $I -o jsonpath='{.spec.rules[0].host}')"
for p in app1 app2; do
  B='{.spec.rules[0].http.paths[?(@.path=="/'$p'")]'
  eq "/$p -> $p-svc" "$p-svc" "$(jp -n $NS get ing $I -o jsonpath="$B.backend.service.name}")"
  eq "/$p port 80" "80" "$(jp -n $NS get ing $I -o jsonpath="$B.backend.service.port.number}")"
  eq "/$p pathType Prefix" "Prefix" "$(jp -n $NS get ing $I -o jsonpath="$B.pathType}")"
done
result
