#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=relative
D=nodeport-deployment
eq "containerPort 80" "80" "$(jp -n $NS get deploy $D -o jsonpath='{.spec.template.spec.containers[0].ports[0].containerPort}')"
eq "nazwa portu http" "http" "$(jp -n $NS get deploy $D -o jsonpath='{.spec.template.spec.containers[0].ports[0].name}')"
eq "protokół TCP" "TCP" "$(jp -n $NS get deploy $D -o jsonpath='{.spec.template.spec.containers[0].ports[0].protocol}')"
eq "typ NodePort" "NodePort" "$(jp -n $NS get svc nodeport-service -o jsonpath='{.spec.type}')"
eq "port 80" "80" "$(jp -n $NS get svc nodeport-service -o jsonpath='{.spec.ports[0].port}')"
eq "nodePort 30080" "30080" "$(jp -n $NS get svc nodeport-service -o jsonpath='{.spec.ports[0].nodePort}')"
eq "protokół Service TCP" "TCP" "$(jp -n $NS get svc nodeport-service -o jsonpath='{.spec.ports[0].protocol}')"
tp=$(jp -n $NS get svc nodeport-service -o jsonpath='{.spec.ports[0].targetPort}')
ok "targetPort = 80 lub http" bash -c "[[ '$tp' == 80 || '$tp' == http ]]"
ok "Service ma endpointy" test -n "$(jp -n $NS get endpoints nodeport-service -o jsonpath='{.subsets[0].addresses[0].ip}')"
eq "curl na NodePort zwraca 200" "200" "$(curl -s -m 5 -o /dev/null -w '%{http_code}' http://127.0.0.1:30080)"
result
