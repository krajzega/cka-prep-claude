#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
W=$(worker_node)
S="ssh -o StrictHostKeyChecking=no -o ConnectTimeout=5 $W"
ok "węzeł Ready" kubectl wait --for=condition=Ready node/$W --timeout=60s
eq "kubelet active" "active" "$($S systemctl is-active kubelet 2>/dev/null)"
eq "kubelet enabled (po restarcie)" "enabled" "$($S systemctl is-enabled kubelet 2>/dev/null)"
ok "cause.txt zawiera kubelet" bash -c "grep -qi kubelet /opt/t14/cause.txt"
result
