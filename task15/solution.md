# Zadanie 15 - rozwiązanie

```bash
grep -E 'listen-client|cert-file|key-file|trusted-ca' /etc/kubernetes/manifests/etcd.yaml
mkdir -p /opt/t15
ETCDCTL_API=3 etcdctl --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key \
  snapshot save /opt/t15/etcd-backup.db
```
Gdy `etcdctl` nie jest zainstalowany na hoście, wywołaj go w podzie etcd i zapisz do katalogu zamontowanego z hosta:
```bash
kubectl -n kube-system exec etcd-controlplane -- etcdctl --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key snapshot save /var/lib/etcd/snap.db
cp /var/lib/etcd/snap.db /opt/t15/etcd-backup.db
```
