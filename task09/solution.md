# Zadanie 09 - rozwiązanie

```yaml
apiVersion: v1
kind: Pod
metadata: {name: gpu-pod, namespace: t09}
spec:
  nodeSelector: {disk: ssd}
  tolerations:
  - {key: dedicated, operator: Equal, value: gpu, effect: NoSchedule}
  containers:
  - {name: web, image: nginx:1.26}
```
Toleration tylko *pozwala* na węzeł z taintem, o wyborze węzła decyduje nodeSelector.
