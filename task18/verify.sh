#!/usr/bin/env bash
# Wspólne funkcje pomocnicze dla skryptów setup.sh / verify.sh
PASS=0; FAIL=0
pass(){ echo "  [PASS] $1"; PASS=$((PASS+1)); }
fail(){ echo "  [FAIL] $1${2:+  (otrzymano: $2)}"; FAIL=$((FAIL+1)); }
# ok "opis" polecenie args...   -> PASS gdy polecenie zwróci kod 0
ok(){ local d="$1"; shift; if "$@" >/dev/null 2>&1; then pass "$d"; else fail "$d"; fi; }
# eq "opis" oczekiwane aktualne
eq(){ local d="$1" exp="$2" act="$3"; if [ "$act" == "$exp" ]; then pass "$d"; else fail "$d" "'$act', oczekiwano '$exp'"; fi; }
result(){ echo "---"; echo "Wynik: $PASS PASS / $FAIL FAIL"; if [ "$FAIL" -eq 0 ]; then echo "ZALICZONE"; exit 0; else echo "NIEZALICZONE"; exit 1; fi; }
fresh_ns(){ kubectl delete ns "$1" --ignore-not-found --wait=true >/dev/null 2>&1; kubectl create ns "$1" >/dev/null; }
worker_node(){ kubectl get nodes -l '!node-role.kubernetes.io/control-plane' -o jsonpath='{.items[0].metadata.name}' 2>/dev/null; }
cp_node(){ kubectl get nodes -l 'node-role.kubernetes.io/control-plane' -o jsonpath='{.items[0].metadata.name}' 2>/dev/null; }
need_worker(){ [ -n "$(worker_node)" ] || { echo "Brak węzła worker (node01) - to zadanie wymaga klastra 2-węzłowego."; exit 1; }; }
jp(){ kubectl "$@" 2>/dev/null; }
NS=t18
eq "Pod Running" "Running" "$(jp -n $NS get pod consumer -o jsonpath='{.status.phase}')"
eq "LOG_LEVEL w kontenerze" "debug" "$(kubectl -n $NS exec consumer -- printenv LOG_LEVEL 2>/dev/null)"
eq "DB_PASSWORD w kontenerze" "S3cret!" "$(kubectl -n $NS exec consumer -- printenv DB_PASSWORD 2>/dev/null)"
eq "plik /etc/db/DB_PASSWORD" "S3cret!" "$(kubectl -n $NS exec consumer -- cat /etc/db/DB_PASSWORD 2>/dev/null)"
eq "mount readOnly" "true" "$(jp -n $NS get pod consumer -o jsonpath='{.spec.containers[0].volumeMounts[?(@.mountPath=="/etc/db")].readOnly}')"
cmref=$(jp -n $NS get pod consumer -o jsonpath='{.spec.containers[0].env[?(@.name=="LOG_LEVEL")].valueFrom.configMapKeyRef.name} {.spec.containers[0].envFrom[*].configMapRef.name}')
ok "zmienna pochodzi z ConfigMap app-settings (env lub envFrom)" bash -c "[[ ' $cmref ' == *' app-settings '* ]]"
scref=$(jp -n $NS get pod consumer -o jsonpath='{.spec.containers[0].env[?(@.name=="DB_PASSWORD")].valueFrom.secretKeyRef.name} {.spec.containers[0].envFrom[*].secretRef.name}')
ok "zmienna pochodzi z Secretu db-secret (env lub envFrom)" bash -c "[[ ' $scref ' == *' db-secret '* ]]"
result
