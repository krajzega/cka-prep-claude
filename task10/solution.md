# Zadanie 10 - rozwiązanie

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata: {name: backend-allow, namespace: t10}
spec:
  podSelector: {matchLabels: {app: backend}}
  policyTypes: [Ingress]
  ingress:
  - from:
    - podSelector: {matchLabels: {role: frontend}}
    ports:
    - {protocol: TCP, port: 80}
```
Uwaga na składnię: `podSelector` i `namespaceSelector` w jednym elemencie `from` to AND, w osobnych elementach to OR.
