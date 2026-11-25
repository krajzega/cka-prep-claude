# Zadanie 17 - rozwiązanie

`/root/work/t17/overlays/prod/kustomization.yaml`:
```yaml
resources:
- ../../base
namespace: t17-prod
namePrefix: prod-
replicas:
- name: web
  count: 3
images:
- name: nginx
  newTag: "1.26"
labels:
- pairs:
    env: prod
```
```bash
kubectl kustomize /root/work/t17/overlays/prod   # podgląd
kubectl apply -k /root/work/t17/overlays/prod
```
`labels` z `pairs` (domyślnie bez `includeSelectors`) nie zmienia selektora Deploymentu.
