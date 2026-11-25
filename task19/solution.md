# Zadanie 19 - rozwiązanie

```bash
cd /root/work/t19
helm install web ./mychart -n t19 --set replicaCount=2 --set service.type=NodePort
helm upgrade web ./mychart -n t19 --reuse-values --set replicaCount=3
helm history web -n t19
helm get values web -n t19
```
Bez `--reuse-values` (lub ponownego podania `service.type`) upgrade wraca do domyślnych wartości chartu i Service znów byłby ClusterIP.
