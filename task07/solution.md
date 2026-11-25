# Zadanie 07 - rozwiązanie

```bash
kubectl -n t07 autoscale deploy php-apache --cpu-percent=50 --min=2 --max=6
kubectl -n t07 get hpa php-apache -o yaml
```
HPA liczy utylizację względem `requests.cpu` (stąd requests w Deploymencie).
