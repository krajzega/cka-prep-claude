# Zadanie 16 - Informacje o klastrze (kubeadm)

Na węźle controlplane zapisz do plików w `/opt/t16/`:

1. `certs.txt` - pełne wyjście polecenia sprawdzającego daty ważności certyfikatów klastra (kubeadm).
2. `version.txt` - wersja serwera API Kubernetes (sam ciąg, np. `v1.xx.y`).
3. `service-cidr.txt` - zakres adresów ClusterIP usług (`--service-cluster-ip-range`) odczytany z konfiguracji kube-apiserver.

Weryfikacja: `./run.sh verify 16`
