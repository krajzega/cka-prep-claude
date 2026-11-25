# Zadanie 11 - rozwiązanie

```bash
kubectl -n t11 create ingress shop --class=nginx \
  --rule="shop.example.com/app1*=app1-svc:80" \
  --rule="shop.example.com/app2*=app2-svc:80"
```
Końcowa `*` w regule daje `pathType: Prefix`. Sprawdź `kubectl -n t11 get ing shop -o yaml`.
