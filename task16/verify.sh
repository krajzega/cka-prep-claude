#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
D=/opt/t16
ok "certs.txt: tabela kubeadm" bash -c "grep -q EXPIRES $D/certs.txt && grep -q apiserver $D/certs.txt"
real=$(kubectl get --raw /version 2>/dev/null | sed -n 's/.*"gitVersion": *"\([^"]*\)".*/\1/p')
eq "version.txt" "$real" "$(tr -d '[:space:]' < $D/version.txt 2>/dev/null)"
cidr=$(grep -oP '(?<=--service-cluster-ip-range=)\S+' /etc/kubernetes/manifests/kube-apiserver.yaml)
eq "service-cidr.txt" "$cidr" "$(tr -d '[:space:]' < $D/service-cidr.txt 2>/dev/null)"
result
