#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
defaults=$(kubectl get sc -o jsonpath='{range .items[?(@.metadata.annotations.storageclass\.kubernetes\.io/is-default-class=="true")]}{.metadata.name}{"\n"}{end}' 2>/dev/null)
eq "jedyna domyślna = local-storage" "local-storage" "$defaults"
eq "provisioner" "rancher.io/local-path" "$(jp get sc local-storage -o jsonpath='{.provisioner}')"
eq "WaitForFirstConsumer" "WaitForFirstConsumer" "$(jp get sc local-storage -o jsonpath='{.volumeBindingMode}')"
eq "reclaimPolicy Retain" "Retain" "$(jp get sc local-storage -o jsonpath='{.reclaimPolicy}')"
ok "legacy-sc nadal istnieje" kubectl get sc legacy-sc
result
