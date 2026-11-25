# Zadanie 04 - rozwiązanie

```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata: {name: data-pvc, namespace: t04}
spec:
  storageClassName: manual
  accessModes: [ReadWriteOnce]
  resources: {requests: {storage: 2Gi}}
---
apiVersion: v1
kind: Pod
metadata: {name: web, namespace: t04}
spec:
  containers:
  - name: web
    image: nginx:1.26
    volumeMounts: [{name: data, mountPath: /usr/share/nginx/html}]
  volumes:
  - name: data
    persistentVolumeClaim: {claimName: data-pvc}
```
`kubectl apply -f`, potem `kubectl -n t04 get pvc,pv`. Wiązanie wymaga zgodności storageClassName, accessModes i pojemności (PV >= request).
