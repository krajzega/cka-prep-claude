# Zadanie 05 - rozwiązanie

`kubectl -n t05 edit deploy legacy-app`, w `spec.template.spec`:
```yaml
      containers:
      - name: app
        ...
        volumeMounts: [{name: logs, mountPath: /var/log}]
      - name: log-shipper
        image: busybox:1.36
        command: ["sh","-c","tail -F /var/log/app.log"]
        volumeMounts: [{name: logs, mountPath: /var/log}]
      volumes:
      - name: logs
        emptyDir: {}
```
Sprawdź: `kubectl -n t05 logs deploy/legacy-app -c log-shipper`.
