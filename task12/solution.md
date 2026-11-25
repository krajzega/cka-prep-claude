# Zadanie 12 - rozwiązanie

```bash
kubectl -n t12 create sa deployer
kubectl -n t12 create role deploy-manager \
  --verb=get,list,watch,create,update,patch --resource=deployments.apps
kubectl -n t12 patch role deploy-manager --type=json -p \
 '[{"op":"add","path":"/rules/-","value":{"apiGroups":[""],"resources":["pods"],"verbs":["get","list"]}}]'
kubectl -n t12 create rolebinding deployer-binding --role=deploy-manager --serviceaccount=t12:deployer
kubectl auth can-i create deployments -n t12 --as=system:serviceaccount:t12:deployer
```
(Drugą regułę można też dodać `kubectl edit role`.)
