# Zadanie 16 - rozwiązanie

```bash
kubeadm certs check-expiration > /opt/t16/certs.txt
kubectl version                                  # Server Version
kubectl get --raw /version | grep gitVersion     # alternatywa
echo v1.xx.y > /opt/t16/version.txt              # wpisz swoją wersję
grep service-cluster-ip-range /etc/kubernetes/manifests/kube-apiserver.yaml
echo 10.96.0.0/12 > /opt/t16/service-cidr.txt    # wpisz swoją wartość
```
