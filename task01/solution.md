# Zadanie 01 - rozwiązanie

```bash
kubectl -n t01 rollout history deploy/web
kubectl -n t01 rollout undo deploy/web
kubectl -n t01 set image deploy/web nginx=nginx:1.26
kubectl -n t01 rollout status deploy/web
```
`rollout undo` wraca do poprzedniej rewizji (bez `--to-revision`). Nazwa kontenera to `nginx` (z `kubectl create deployment`).
