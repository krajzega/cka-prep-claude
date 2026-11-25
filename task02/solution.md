# Zadanie 02 - rozwiązanie

```bash
kubectl -n relative patch deploy nodeport-deployment --type=json -p \
 '[{"op":"add","path":"/spec/template/spec/containers/0/ports","value":[{"containerPort":80,"name":"http","protocol":"TCP"}]}]'

kubectl -n relative expose deploy nodeport-deployment --name nodeport-service \
  --type NodePort --port 80 --target-port http --protocol TCP --dry-run=client -o yaml > svc.yaml
# w svc.yaml dopisz pod ports[0]:  nodePort: 30080
kubectl apply -f svc.yaml
```
`kubectl expose` nie ma flagi `--node-port`; `--port` to port Service, nie nodePort. Punkt 3 spełnia `type: NodePort`.
