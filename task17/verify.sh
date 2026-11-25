#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
D=/root/work/t17
NS=t17-prod
ok "overlay renderuje się" kubectl kustomize $D/overlays/prod
ok "base bez zmian (replicas: 1, 1.25)" bash -c "grep -q 'replicas: 1' $D/base/deployment.yaml && grep -q 'nginx:1.25' $D/base/deployment.yaml"
kubectl -n $NS rollout status deploy/prod-web --timeout=90s >/dev/null 2>&1
eq "3 repliki gotowe" "3" "$(jp -n $NS get deploy prod-web -o jsonpath='{.status.readyReplicas}')"
eq "obraz nginx:1.26" "nginx:1.26" "$(jp -n $NS get deploy prod-web -o jsonpath='{.spec.template.spec.containers[0].image}')"
eq "etykieta env=prod" "prod" "$(jp -n $NS get deploy prod-web -o jsonpath='{.metadata.labels.env}')"
result
