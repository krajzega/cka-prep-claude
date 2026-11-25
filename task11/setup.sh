#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t11
for a in app1 app2; do
  kubectl -n t11 create deployment $a --image=nginx:1.26
  kubectl -n t11 expose deployment $a --name=$a-svc --port=80
done
