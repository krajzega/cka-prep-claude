# Zadanie 20 - rozwiązanie

```bash
grep staticPodPath /var/lib/kubelet/config.yaml    # /etc/kubernetes/manifests
cat > /etc/kubernetes/manifests/static-web.yaml <<EOF
apiVersion: v1
kind: Pod
metadata:
  name: static-web
  namespace: t20
spec:
  containers:
  - name: web
    image: nginx:1.26
    ports: [{containerPort: 80}]
EOF
kubectl -n t20 get pods    # static-web-controlplane
```
Kubelet sam tworzy pod i "mirror pod" w API; nazwa dostaje sufiks z nazwą węzła. Usuwa się go kasując plik manifestu.
