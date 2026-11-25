#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
set -eo pipefail
fresh_ns t10
kubectl -n t10 run backend --image=nginx:1.26 --labels=app=backend
kubectl -n t10 run frontend --image=busybox:1.36 --labels=role=frontend -- sleep 3600
kubectl -n t10 run other --image=busybox:1.36 --labels=role=other -- sleep 3600
