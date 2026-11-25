# Zadanie 06 - rozwiązanie

Diagnoza: `kubectl -n t06 describe rs` -> zdarzenie FailedCreate: *must specify limits/requests*.
```bash
kubectl -n t06 set resources deploy api --requests=cpu=100m,memory=128Mi --limits=cpu=200m,memory=256Mi
kubectl -n t06 rollout status deploy/api
```
Suma: 3 x 100m = 300m < 1 CPU, 3 x 256Mi < 2Gi, więc mieści się w quocie.
