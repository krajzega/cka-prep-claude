# Zadanie 11 - Ingress z dwiema ścieżkami

**Namespace:** `t11`

Utwórz Ingress `shop` w ns `t11`:
- `ingressClassName: nginx`, host `shop.example.com`,
- ścieżka `/app1` (pathType Prefix) -> Service `app1-svc`, port 80,
- ścieżka `/app2` (pathType Prefix) -> Service `app2-svc`, port 80.

Weryfikacja: `./run.sh verify 11`
