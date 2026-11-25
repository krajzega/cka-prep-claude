# Zadanie 18 - rozwiązanie

```bash
kubectl -n t18 create configmap app-settings --from-literal=LOG_LEVEL=debug
kubectl -n t18 create secret generic db-secret --from-literal=DB_PASSWORD='S3cret!'
```
```yaml
apiVersion: v1
kind: Pod
metadata: {name: consumer, namespace: t18}
spec:
  containers:
  - name: c
    image: busybox:1.36
    command: ["sleep","3600"]
    env:
    - name: LOG_LEVEL
      valueFrom: {configMapKeyRef: {name: app-settings, key: LOG_LEVEL}}
    - name: DB_PASSWORD
      valueFrom: {secretKeyRef: {name: db-secret, key: DB_PASSWORD}}
    volumeMounts: [{name: db, mountPath: /etc/db, readOnly: true}]
  volumes:
  - name: db
    secret: {secretName: db-secret}
```
