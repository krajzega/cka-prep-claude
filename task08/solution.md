# Zadanie 08 - rozwiązanie

```bash
kubectl get pc
kubectl create pc high-priority --value=19999 --description="t08"
kubectl -n t08 patch deploy critical -p '{"spec":{"template":{"spec":{"priorityClassName":"high-priority"}}}}'
```
Najwyższa klasa użytkownika to `user-b` = 20000, więc 19999.
