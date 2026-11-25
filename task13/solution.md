# Zadanie 13 - rozwiązanie

```bash
kubectl -n t13 get pods
kubectl -n t13 describe pod -l app=broken    # 1) FailedScheduling: nodeSelector disktype=nvme
kubectl -n t13 edit deploy broken            # usuń nodeSelector
kubectl -n t13 describe pod -l app=broken    # 2) CreateContainerConfigError: configmap "app-conf" not found
kubectl -n t13 edit deploy broken            # configMapKeyRef.name: app-config
kubectl -n t13 rollout status deploy/broken
```
