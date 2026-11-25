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
NS=t05
kubectl -n $NS rollout status deploy/legacy-app --timeout=90s >/dev/null 2>&1
names=$(jp -n $NS get deploy legacy-app -o jsonpath='{.spec.template.spec.containers[*].name} {.spec.template.spec.initContainers[*].name}')
ok "kontenery app i log-shipper (zwykły lub natywny sidecar)" bash -c "[[ ' $names ' == *' app '* && ' $names ' == *' log-shipper '* ]]"
eq "wolumen emptyDir" "logs" "$(jp -n $NS get deploy legacy-app -o jsonpath='{.spec.template.spec.volumes[?(@.emptyDir)].name}')"
mnt=$(jp -n $NS get deploy legacy-app -o jsonpath='{.spec.template.spec.containers[*].volumeMounts[*].mountPath} {.spec.template.spec.initContainers[*].volumeMounts[*].mountPath}')
eq "oba kontenery montują /var/log" "2" "$(echo "$mnt" | grep -o '/var/log' | wc -l)"
sleep 3
ok "log-shipper widzi logi aplikacji" bash -c "kubectl -n $NS logs deploy/legacy-app -c log-shipper --tail=5 | grep -q hello"
result
