#!/usr/bin/env bash
# Użycie: ./run.sh setup N | task N | verify N | solution N | verify-all | cleanup
cd "$(dirname "$0")" || exit 1
n=$(printf "%02d" "${2:-0}")
case "$1" in
  setup)    bash "task$n/setup.sh" ;;
  task)     cat "task$n/task.md" ;;
  verify)   bash "task$n/verify.sh" ;;
  solution) cat "task$n/solution.md" ;;
  verify-all)
    ok=0
    for d in task*/; do
      out=$(bash "$d/verify.sh" 2>&1); last=$(echo "$out" | tail -1)
      printf "%-8s %s\n" "${d%/}" "$last"; [ "$last" == "ZALICZONE" ] && ok=$((ok+1))
    done
    echo "=== Zaliczone: $ok / 20 ===" ;;
  cleanup)
    source ./lib.sh
    W=$(worker_node)
    [ -n "$W" ] && { kubectl taint node "$W" dedicated- 2>/dev/null; kubectl label node "$W" disk- 2>/dev/null; }
    for i in $(seq -w 1 20); do kubectl delete ns "t$i" --ignore-not-found --wait=false; done
    kubectl delete ns relative t17-prod --ignore-not-found --wait=false
    kubectl delete pc user-a user-b high-priority --ignore-not-found
    kubectl delete sc local-storage legacy-sc --ignore-not-found
    rm -f /etc/kubernetes/manifests/static-web.yaml
    echo "Posprzątano (StorageClass: przywróć ręcznie default dla local-path, jeśli potrzebny)." ;;
  *) echo "Użycie: ./run.sh setup|task|verify|solution N | verify-all | cleanup" ;;
esac
