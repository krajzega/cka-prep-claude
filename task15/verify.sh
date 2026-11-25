#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
F=/opt/t15/etcd-backup.db
ok "plik istnieje i > 100 KB" bash -c "[ -f $F ] && [ \$(stat -c %s $F) -gt 102400 ]"
ok "snapshot zawiera klucz before-backup" grep -aq "before-backup" "$F"
if command -v etcdutl >/dev/null; then ok "etcdutl snapshot status" etcdutl snapshot status "$F"
elif command -v etcdctl >/dev/null; then ok "etcdctl snapshot status" env ETCDCTL_API=3 etcdctl snapshot status "$F"; fi
result
